"""식단 AI 맞춤 조언 — 규칙 한 줄 + 다음 할 일 한 문장. (#2251)

회의 결정 3번: **수치는 규칙이 정확히 계산**하고, 원인 메뉴·구체적 대안은 AI 가 짚는다.
대원칙은 "AI 는 트레이너 조언과 상충하지 않는다" 다.

오늘:
  * 규칙 한 줄 — 오늘 합계를 목표와 견준다. 두 끼니 이상 적었고 한 끼니가 눈에 띄게
    많거나(나트륨·칼로리) 적으면(단백질) **그 끼니를 원인으로** 덧붙인다(#3561).
    합계 수치는 위 요약 카드가 크게 보여 주므로 따로 되풀이하지 않는다.
  * 기록이 하나라도 있으면 언제나 피드백을 준다. 빈 끼니를 "적지 않은 끼니가 있나요?"
    로 묻던 분기는 없앴다(#3561) — 저녁 시각이 지나도 비어 있으면 "저녁이 아직이면"
    으로 다음 식사를 권한다.
  * 다음 식사 한 문장 — 4주 추천 메뉴 리스트(`diet_menu_plan`)에서 오늘 가장 큰
    부족·초과를 메우는 태그의 메뉴를 고른다. 고른 이유가 오늘 실제로 필요한 것이면
    **이유 한 문장**을 붙인다. **이 조회에서는 AI 를 부르지 않는다**
    (리스트가 없을 때 만드는 한 번만 부른다). 끼니를 기록할 때마다 다시 계산한다.
  * 추천 이유가 충족되면 다른 메뉴로 바뀐다 — 그 태그의 부족·초과가 풀리면 다음
    태그의 메뉴를 고른다.
  * 최근 3일 안에 추천한 메뉴는 뒤로 미룬다. 같은 날 안에서는 이 기준이 바뀌지 않아
    기록이 그대로면 같은 메뉴가 나온다.
"""
from __future__ import annotations

import json
import uuid
from dataclasses import dataclass, field
from datetime import date, datetime, time, timedelta

from sqlalchemy import select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.core import clock
from app.data import diet_menu_catalog as catalog
from app.models.models import DietAdviceState
from app.services import diet_coach_inputs as inputs
from app.services import diet_menu_plan
from app.services.diet_advice_copy import Line, line

#: 상태 행의 `lang` 칸에 적는 값. 조언은 한국어로만 만든다 — 칸은 유일 키에 남아
#: 있어 같은 값으로 채운다.
STATE_LANG = "ko"

PERIOD_TODAY = "today"

MAIN_SLOTS = (catalog.SLOT_BREAKFAST, catalog.SLOT_LUNCH, catalog.SLOT_DINNER)
#: 다음 식사는 이 시각 전의 끼니 가운데서 고른다. 저녁 시각이 지났는데 저녁이 비어
#: 있으면 "저녁이 아직이면" 으로 권한다.
MEAL_DEADLINES = {
    catalog.SLOT_BREAKFAST: time(11, 0),
    catalog.SLOT_LUNCH: time(15, 0),
    catalog.SLOT_DINNER: time(21, 0),
}

#: 단백질이 이만큼 모자라면 말하고, 채울 메뉴를 고른다. 실효 목표 기준이다 —
#: 회원 코칭 문턱은 `diet_coach_inputs` 한 곳에 있다(#3270).
PROTEIN_GAP_G = inputs.COACH_PROTEIN_GAP_G
#: 칼로리가 목표의 이 배수를 넘으면 초과로 말한다.
CALORIE_OVER_RATIO = 1.1
#: 다음 식사를 고를 때 "이미 많다" 로 보는 선. 하루가 끝나기 전이라 한도보다 낮게 잡는다.
SODIUM_HIGH_RATIO = 0.6
CALORIE_HIGH_RATIO = 0.9
SUGAR_HIGH_RATIO = 0.7
#: 저녁까지 먹고도 칼로리가 이보다 적으면 간식으로 채우자고 한다.
CALORIE_LOW_RATIO = 0.7
#: 원인 끼니는 다른 끼니와 하루 목표의 이 비율 이상 차이 날 때만 짚는다(#3561).
#: 차이가 작으면 원인을 지어내지 않는다.
CAUSE_GAP_RATIO = 0.1
#: 최근 며칠 안에 추천한 메뉴를 뒤로 미룰지.
RECENT_PICK_DAYS = 3

#: 급한 태그가 없을 때의 순서. `든든한` 은 칼로리가 모자랄 때만 고른다.
_DEFAULT_TAGS = [t for t in catalog.TAGS if t != catalog.TAG_CALORIE_HIGH]


@dataclass(frozen=True)
class DietAdvice:
    period: str
    from_date: str
    to_date: str
    days_logged: int
    analysis: Line
    action: Line | None
    #: 다음 할 일 문장의 출처 — `plan`(추천 메뉴 리스트)·`rules`·`llm`. 없으면 None.
    action_source: str | None
    #: 홈 코칭 시트용 긴 문장(#3549). `이번 주` 의 AI 가 짧은 문장과 함께 준 것이고,
    #: 다른 기간이나 AI 가 실패한 때는 None 이다.
    detail: str | None = None


@dataclass(frozen=True)
class SlotTotals:
    """주 끼니 하나의 합계(반올림한 값) — 원인 끼니를 고를 때 쓴다."""

    kcal: int
    protein_g: int
    sodium_mg: int


@dataclass(frozen=True)
class TodayTotals:
    kcal: int
    protein_g: float
    sodium_mg: int
    sugar_g: float
    slots: frozenset[str]
    has_entries: bool
    #: 기록한 주 끼니(아침·점심·저녁)별 합계. 간식은 넣지 않는다.
    per_slot: dict[str, SlotTotals] = field(default_factory=dict)


def today_totals(entries) -> TodayTotals:
    per_slot = {
        slot: SlotTotals(
            kcal=round(sum(e.total_calories for e in of_slot)),
            protein_g=round(sum(e.protein_g for e in of_slot)),
            sodium_mg=round(sum(e.sodium_mg for e in of_slot)),
        )
        for slot in MAIN_SLOTS
        if (of_slot := [e for e in entries if e.meal_type == slot])
    }
    return TodayTotals(
        kcal=round(sum(e.total_calories for e in entries)),
        protein_g=sum(e.protein_g for e in entries),
        sodium_mg=round(sum(e.sodium_mg for e in entries)),
        sugar_g=sum(e.sugar_g for e in entries),
        slots=frozenset(e.meal_type for e in entries),
        has_entries=bool(entries),
        per_slot=per_slot,
    )


def cause_slot(values: dict[str, int], target: float, *, lowest: bool = False) -> str | None:
    """가장 많은(또는 적은) 주 끼니. 두 끼니 이상이고, 다음 끼니와 목표의
    `CAUSE_GAP_RATIO` 이상 차이 날 때만 — 아니면 None."""
    if len(values) < 2:
        return None
    order = [s for s in MAIN_SLOTS if s in values]
    ranked = sorted(order, key=lambda s: values[s], reverse=not lowest)
    first, second = ranked[0], ranked[1]
    if abs(values[first] - values[second]) < target * CAUSE_GAP_RATIO:
        return None
    return first


def next_slot(slots: frozenset[str], at: time) -> str | None:
    """다음에 먹을 끼니. 이미 적은 끼니보다 뒤이고, 시각이 지나지 않은 첫 끼니다.

    없으면(저녁까지 적었거나 밤이 늦었다) None — 간식을 볼 차례다.
    """
    logged = [i for i, s in enumerate(MAIN_SLOTS) if s in slots]
    after = max(logged) if logged else -1
    for i, slot in enumerate(MAIN_SLOTS):
        if i > after and at < MEAL_DEADLINES[slot]:
            return slot
    return None


def needs_today(t: TodayTotals, targets: inputs.DietTargets) -> list[str]:
    """오늘 합계가 가리키는 태그를 급한 순서로.

    아직 아무것도 적지 않았으면 급한 것이 없다 — 먹기 전부터 "단백질이 모자라다" 고
    보면 아침마다 같은 이유의 메뉴만 나온다.
    """
    needs: list[str] = []
    if not t.has_entries:
        return needs
    if t.sodium_mg >= targets.sodium_mg * SODIUM_HIGH_RATIO:
        needs.append(catalog.TAG_SODIUM_LOW)
    if targets.protein_g - t.protein_g >= PROTEIN_GAP_G:
        needs.append(catalog.TAG_PROTEIN_HIGH)
    if t.kcal >= targets.calories * CALORIE_HIGH_RATIO:
        needs.append(catalog.TAG_CALORIE_LOW)
    if t.sugar_g >= targets.sugar_g * SUGAR_HIGH_RATIO:
        needs.append(catalog.TAG_SUGAR_LOW)
    return needs


def snack_needs(t: TodayTotals, targets: inputs.DietTargets) -> list[str]:
    """저녁 뒤 간식으로 채울 것. 줄여야 하는 것(나트륨·당류)은 간식으로 채우지 않는다."""
    needs: list[str] = []
    if targets.protein_g - t.protein_g >= PROTEIN_GAP_G:
        needs.append(catalog.TAG_PROTEIN_HIGH)
    if t.kcal <= targets.calories * CALORIE_LOW_RATIO:
        needs.append(catalog.TAG_CALORIE_HIGH)
    return needs


def satisfied_today(t: TodayTotals, targets: inputs.DietTargets) -> set[str]:
    """오늘 이미 채운 이유. 급한 것이 없을 때도 이 태그의 메뉴는 고르지 않는다 —
    "추천 이유가 충족되면 다른 메뉴로" 바뀌어야 한다."""
    done: set[str] = set()
    if t.has_entries and targets.protein_g - t.protein_g < PROTEIN_GAP_G:
        done.add(catalog.TAG_PROTEIN_HIGH)
    return done


def pick_menu(
    menus: list[diet_menu_plan.PlanMenu],
    needs: list[str],
    recent: set[str],
    satisfied: set[str] = frozenset(),
) -> diet_menu_plan.PlanMenu | None:
    """급한 태그부터, 최근에 추천하지 않은 메뉴를 고른다.

    급한 태그의 메뉴가 모두 최근에 추천한 것이면, 다른 태그로 넘어가기보다 그 태그의
    메뉴를 다시 쓴다 — 이유가 맞는 메뉴가 새 메뉴보다 중요하다. 오늘 이미 채운
    이유([satisfied])의 메뉴는 다른 메뉴가 있는 한 고르지 않는다.
    """
    order = needs + [t for t in _DEFAULT_TAGS if t not in needs and t not in satisfied]
    if catalog.TAG_CALORIE_LOW in needs and catalog.TAG_CALORIE_HIGH in order:
        order.remove(catalog.TAG_CALORIE_HIGH)
    for tag in order:
        of_tag = [m for m in menus if m.tag == tag]
        fresh = [m for m in of_tag if diet_menu_plan.norm_name(m.name) not in recent]
        if fresh:
            return fresh[0]
        if of_tag and tag in needs:
            return of_tag[0]
    return menus[0] if menus else None


def analysis_today(t: TodayTotals, targets: inputs.DietTargets) -> Line:
    if not t.has_entries:
        return line("today_empty")
    slots = t.per_slot
    if t.sodium_mg > targets.sodium_mg:
        values = {s: v.sodium_mg for s, v in slots.items()}
        if (slot := cause_slot(values, targets.sodium_mg)) is not None:
            return line("today_sodium_over_slot", sodium_mg=t.sodium_mg, slot=slot,
                        slot_sodium_mg=values[slot])
        return line("today_sodium_over", sodium_mg=t.sodium_mg)
    if t.kcal > targets.calories * CALORIE_OVER_RATIO:
        values = {s: v.kcal for s, v in slots.items()}
        if (slot := cause_slot(values, targets.calories)) is not None:
            return line("today_calorie_over_slot", kcal=t.kcal, slot=slot, slot_kcal=values[slot])
        return line("today_calorie_over", kcal=t.kcal)
    gap = round(targets.protein_g - t.protein_g)
    if gap >= PROTEIN_GAP_G:
        values = {s: v.protein_g for s, v in slots.items()}
        if (slot := cause_slot(values, targets.protein_g, lowest=True)) is not None:
            return line("today_protein_left_slot", protein_g=gap, slot=slot,
                        slot_protein_g=values[slot])
        return line("today_protein_left", protein_g=gap)
    return line("today_balanced", kcal=t.kcal)


@dataclass(frozen=True)
class TodayDecision:
    """오늘 조언에서 DB 없이 정해지는 것. 데모(`period_advice.dart`)가 같은 규칙을 옮긴다."""

    analysis: Line
    #: 메뉴를 고를 끼니(`breakfast`…`snack`). None 이면 메뉴를 고르지 않는다.
    slot: str | None
    needs: list[str]
    satisfied: set[str]
    #: 메뉴 없이 정해진 다음 할 일(마무리). 메뉴를 고르면 덮어쓴다.
    action: Line | None
    action_source: str | None
    #: 그 끼니의 시각이 지났는데 비어 있다 — "저녁이 아직이면" 으로 권한다.
    late: bool = False


def decide_today(t: TodayTotals, targets: inputs.DietTargets, at: time) -> TodayDecision:
    analysis = analysis_today(t, targets)
    slot = next_slot(t.slots, at)
    late = False
    if slot is None and t.has_entries and catalog.SLOT_DINNER not in t.slots:
        # 저녁 시각이 지났는데 저녁이 없다 — 아직 안 먹었을 수 있다.
        slot, late = catalog.SLOT_DINNER, True
    if slot is not None:
        needs = needs_today(t, targets)
    elif t.has_entries:
        needs = snack_needs(t, targets)
        slot = catalog.SLOT_SNACK if needs else None
    else:
        needs = []
    if slot is None:
        done = line("today_done") if t.has_entries else None
        return TodayDecision(analysis, None, [], set(), done, "rules" if done else None)
    return TodayDecision(analysis, slot, needs, satisfied_today(t, targets), None, None, late)


def menu_line(decision: TodayDecision, menu: diet_menu_plan.PlanMenu) -> Line:
    """다음 식사 문장. 고른 메뉴의 태그가 오늘 필요한 것이면 이유를 붙인다(#3561)."""
    # 키워드는 문장에 싣지 않지만 값으로는 준다 — 앱이 따로 보여 줄 수 있다.
    slot = decision.slot
    why = {"reason": menu.tag} if menu.tag in decision.needs else {}
    suffix = "_why" if why else ""
    if slot == catalog.SLOT_SNACK:
        return line(f"next_snack{suffix}", menu=menu.name, keyword=menu.keyword, **why)
    key = "next_meal_late" if decision.late else "next_meal"
    return line(f"{key}{suffix}", slot=slot, menu=menu.name, keyword=menu.keyword, **why)


# ── 추천한 메뉴 기억 ─────────────────────────────────────────────────────


def _recent_picks(db: Session, user_id: str, today: date) -> set[str]:
    since = (today - timedelta(days=RECENT_PICK_DAYS)).isoformat()
    rows = db.scalars(
        select(DietAdviceState)
        .where(DietAdviceState.user_id == user_id)
        .where(DietAdviceState.period == PERIOD_TODAY)
        .where(DietAdviceState.key_date >= since)
        .where(DietAdviceState.key_date < today.isoformat())
    ).all()
    names: set[str] = set()
    for row in rows:
        try:
            picks = json.loads(row.payload_json or "{}").get("picks", [])
        except (ValueError, AttributeError):
            continue
        names.update(diet_menu_plan.norm_name(str(p)) for p in picks)
    return names


def _remember_pick(db: Session, user_id: str, today: date, name: str) -> None:
    key = today.isoformat()
    row = db.scalar(
        select(DietAdviceState)
        .where(DietAdviceState.user_id == user_id)
        .where(DietAdviceState.period == PERIOD_TODAY)
        .where(DietAdviceState.key_date == key)
        .where(DietAdviceState.lang == STATE_LANG)
    )
    if row is None:
        db.add(DietAdviceState(
            id=f"dadv-{uuid.uuid4().hex[:16]}", user_id=user_id, period=PERIOD_TODAY,
            key_date=key, lang=STATE_LANG, payload_json=json.dumps({"picks": [name]}, ensure_ascii=False),
        ))
        try:
            db.commit()
        except IntegrityError:
            # 같은 회원의 두 요청이 동시에 처음 기록했다 — 한쪽이 남았으면 충분하다.
            db.rollback()
        return
    payload = json.loads(row.payload_json or "{}")
    picks = payload.get("picks", [])
    if name in picks:
        return
    payload["picks"] = [*picks, name]
    row.payload_json = json.dumps(payload, ensure_ascii=False)
    db.commit()


# ── 오늘 ────────────────────────────────────────────────────────────────


def today_advice(
    db: Session,
    user_id: str,
    *,
    use_llm: bool = True,
    now: datetime | None = None,
) -> DietAdvice:
    now = now or clock.now()
    today = now.date()
    at = now.timetz().replace(tzinfo=None)

    entries = inputs.entries_between(db, user_id, today, today)
    totals = today_totals(entries)
    targets = inputs.targets_of(inputs.load_profile(db, user_id))
    decision = decide_today(totals, targets, at)

    action, source = decision.action, decision.action_source
    if decision.slot is not None:
        plan = diet_menu_plan.get_plan(db, user_id, use_llm=use_llm, now=now)
        menu = pick_menu(
            plan.for_slot(decision.slot), decision.needs, _recent_picks(db, user_id, today),
            decision.satisfied,
        )
        if menu is not None:
            _remember_pick(db, user_id, today, menu.name)
            action, source = menu_line(decision, menu), "plan"
    analysis = decision.analysis

    return DietAdvice(
        period=PERIOD_TODAY,
        from_date=today.isoformat(),
        to_date=today.isoformat(),
        days_logged=1 if totals.has_entries else 0,
        analysis=analysis,
        action=action,
        action_source=source,
    )


# ── 만든 조언 보관(이번 주·전체) ─────────────────────────────────────────


def load_state(
    db: Session, user_id: str, period: str, key_date: str
) -> DietAdviceState | None:
    return db.scalar(
        select(DietAdviceState)
        .where(DietAdviceState.user_id == user_id)
        .where(DietAdviceState.period == period)
        .where(DietAdviceState.key_date == key_date)
        .where(DietAdviceState.lang == STATE_LANG)
    )


def _line_payload(ln: Line | None) -> dict | None:
    if ln is None:
        return None
    return {"key": ln.key, "params": ln.params, "raw": ln.raw}


def _line_from(data: dict | None) -> Line | None:
    if not data:
        return None
    return Line(key=data.get("key"), params=data.get("params") or {}, raw=data.get("raw") or "")


def advice_payload(advice: DietAdvice) -> dict:
    return {
        "from_date": advice.from_date,
        "to_date": advice.to_date,
        "days_logged": advice.days_logged,
        "analysis": _line_payload(advice.analysis),
        "action": _line_payload(advice.action),
        "action_source": advice.action_source,
        "detail": advice.detail,
    }


def advice_from_state(period: str, row: DietAdviceState) -> DietAdvice | None:
    try:
        data = json.loads(row.payload_json or "{}")
        analysis = _line_from(data["analysis"])
    except (ValueError, KeyError, TypeError):
        return None
    if analysis is None:
        return None
    return DietAdvice(
        period=period,
        from_date=data.get("from_date", ""),
        to_date=data.get("to_date", ""),
        days_logged=int(data.get("days_logged", 0)),
        analysis=analysis,
        action=_line_from(data.get("action")),
        action_source=data.get("action_source"),
        detail=data.get("detail") if isinstance(data.get("detail"), str) else None,
    )


def cached_advice(
    db: Session, user_id: str, period: str, key_date: str, now: datetime
) -> DietAdvice | None:
    """보관한 조언. 없거나, AI 실패로 둔 대체 문장의 재시도 시각이 지났으면 None."""
    row = load_state(db, user_id, period, key_date)
    if row is None:
        return None
    if row.retry_after is not None:
        retry = row.retry_after if row.retry_after.tzinfo else row.retry_after.replace(tzinfo=clock.SEOUL)
        if retry <= now:
            return None
    return advice_from_state(period, row)


def store_advice(
    db: Session,
    user_id: str,
    period: str,
    key_date: str,
    advice: DietAdvice,
    *,
    retry_after: datetime | None,
    generations: int | None = None,
) -> None:
    """만든 조언을 둔다. 같은 날(주)의 것이 있으면 갈아 끼운다.

    [generations] 는 그날 이 조언을 만든 횟수다 — `이번 주` 가 하루 상한을 지키는 데
    쓴다(`week_advice_refresh`, #3549).
    """
    data = advice_payload(advice)
    if generations is not None:
        data["generations"] = generations
    payload = json.dumps(data, ensure_ascii=False)
    row = load_state(db, user_id, period, key_date)
    if row is None:
        db.add(DietAdviceState(
            id=f"dadv-{uuid.uuid4().hex[:16]}", user_id=user_id, period=period,
            key_date=key_date, lang=STATE_LANG, payload_json=payload, retry_after=retry_after,
        ))
    else:
        row.payload_json = payload
        row.retry_after = retry_after
    try:
        db.commit()
    except IntegrityError:
        # 같은 회원의 두 요청이 동시에 처음 만들었다 — 먼저 들어간 것이 남으면 충분하다.
        db.rollback()
