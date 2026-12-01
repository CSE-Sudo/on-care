"""식단 AI 맞춤 조언의 문장 키·값과 한국어 문장. (#2251)

조언은 **규칙 한 줄 + 다음 할 일 한 문장**이다(회의 결정 3번). 두 문장 모두 로케일과
무관한 키와 값으로도 나간다 — 앱이 자기 번역(ARB)으로 그린다. 운동 조언
(`exercise_advice`, #2210)과 같은 방식이다.

AI 가 만든 문장은 키가 없다. 받은 문장을 그대로 싣는다.

한국어 문장(`message`)은 두 문장을 이어 계속 함께 나간다. 키를 모르는 옛 앱이 그것을
읽는다. 그 문장은 아래 틀(`_KO`) 하나에서만 만든다 — 앱의 한국어 ARB 가 같은 틀을
옮겨 적는다.

**굵게 보일 곳은 `**` 로 감싼다.** 메뉴 이름과 규칙이 계산한 수치다. 앱은 이 표시를
굵은 글씨로 그리고, `message` 에서는 뗀다.

이번 주·전체는 **두 문장을 합쳐 45자 안팎**이다(#1574 의 한 문장 반). `오늘` 은 합계
수치를 위 요약 카드가 이미 크게 보여 주므로, 문장마다 **원인 끼니**와 **추천 이유**를
한 문장씩 더 붙일 수 있다(#3561) — 그래도 네 문장, 100자 안이다. 메뉴 이름은 리스트를
만들 때 12자로 막았다(`diet_menu_plan.NAME_MAX`). 추천 이유 키워드(`저나트륨` 등)는
문장에 싣지 않고 값(`keyword`)으로만 준다 — 이유는 `reason` 문장이 말한다.
"""
from __future__ import annotations

from dataclasses import dataclass, field

#: 끼니 코드 → 한국어. 모두 받침이 있어 "은"·"이" 를 붙인다.
SLOT_LABELS_KO = {"breakfast": "아침", "lunch": "점심", "dinner": "저녁"}
#: 추천 메뉴 태그 → 그 메뉴를 고른 이유(#3561). 오늘 실제로 필요한 태그일 때만 붙는다.
REASON_KO = {
    "protein_high": "부족한 단백질을 채울 수 있어요.",
    "sodium_low": "나트륨이 적어 부담이 덜해요.",
    "calorie_low": "열량이 낮아 부담이 덜해요.",
    "calorie_high": "모자란 열량을 채울 수 있어요.",
    "sugar_low": "당류가 적어 부담이 덜해요.",
    "fiber_high": "식이섬유를 채울 수 있어요.",
}
#: 이번 주 조언이 가리키는 주. 월·화에 이번 주 기록이 모자라면 지난주를 돌아본다.
SCOPE_LABELS_KO = {"this": "이번 주", "last": "지난주"}

_KO: dict[str, str] = {
    # 오늘 — 규칙 한 줄 (#2251)
    "today_empty": "오늘 식단 기록이 아직 없어요.",
    "today_sodium_over": "나트륨 **{sodium_mg:,}mg**, 목표 초과예요.",
    "today_calorie_over": "오늘 **{kcal:,}kcal**, 목표 초과예요.",
    "today_protein_left": "단백질 **{protein_g}g** 더 필요해요.",
    "today_balanced": "오늘 **{kcal:,}kcal**, 균형이 좋아요.",
    # 오늘 — 규칙 한 줄 + 원인 끼니 (#3561). 두 끼니 이상이고 차이가 뚜렷할 때만.
    "today_sodium_over_slot": (
        "나트륨 **{sodium_mg:,}mg**, 목표 초과예요. "
        "{slot_ko} 나트륨이 **{slot_sodium_mg:,}mg**으로 가장 많았어요."
    ),
    "today_calorie_over_slot": (
        "오늘 **{kcal:,}kcal**, 목표 초과예요. "
        "{slot_ko}이 **{slot_kcal:,}kcal**로 가장 많았어요."
    ),
    "today_protein_left_slot": (
        "단백질 **{protein_g}g** 더 필요해요. "
        "{slot_ko} 단백질이 **{slot_protein_g}g**으로 가장 적었어요."
    ),
    # 오늘 — 다음 식사 (#2251). `_why` 는 추천 이유를 붙인다(#3561).
    "next_meal": "{slot_ko}은 **{menu}** 어때요?",
    "next_meal_why": "{slot_ko}은 **{menu}** 어때요? {reason_ko}",
    # 그 끼니의 시각이 지났는데 비어 있다 — 아직 안 먹었을 수 있다(#3561).
    "next_meal_late": "{slot_ko}이 아직이면 **{menu}** 어때요?",
    "next_meal_late_why": "{slot_ko}이 아직이면 **{menu}** 어때요? {reason_ko}",
    "next_snack": "간식으로 **{menu}** 어때요?",
    "next_snack_why": "간식으로 **{menu}** 어때요? {reason_ko}",
    "today_done": "오늘 식단을 잘 마무리했어요!",
    # 이번 주 — 규칙 한 줄 (#2253). scope: this(이번 주)|last(지난주, 월·화 회고)
    "week_empty": "이번 주 식단 기록이 아직 없어요.",
    "week_skip_breakfast": "{scope_ko} 아침을 **{days}번** 걸렀어요.",
    "week_skip_breakfast_snack": "{scope_ko} 아침 거른 {days}일 중 **{snack_days}일** 간식을 드셨어요.",
    "week_focus_sodium": "{scope_ko} 나트륨을 **{days}일** 넘겼어요.",
    "week_focus_calorie": "{scope_ko} 칼로리 목표를 **{days}일** 넘겼어요.",
    "week_focus_sugar": "{scope_ko} 당류를 **{days}일** 넘겼어요.",
    "week_focus_protein": "{scope_ko} 단백질이 **{days}일** 부족했어요.",
    "week_good": "{scope_ko} 기록한 **{days}일** 모두 목표 안이에요.",
    # 이번 주·전체 — 다음 할 일. AI 가 실패했을 때 쓰는 규칙 문장이다 (#2253)
    "week_empty_hint": "한 끼만 남겨도 흐름이 보여요.",
    "tip_breakfast": "삶은 달걀로 아침을 챙겨요.",
    "tip_sodium": "국물은 남기고 건더기 위주로 드세요.",
    "tip_calorie": "저녁 양을 조금만 줄여 봐요.",
    "tip_sugar": "단 음료 대신 물이나 차를 드세요.",
    "tip_protein": "끼니마다 달걀·두부를 더해 봐요.",
    "tip_keep": "지금 흐름을 그대로 이어 가요!",
    # 전체(최근 4주) — 규칙 한 줄 (#2254)
    "all_few_records": "최근 4주 기록이 **{days}일**이에요.",
    "all_slot_sodium": "최근 4주 {slot_ko} 나트륨이 **{days}번** 높았어요.",
    "all_carb_heavy": "최근 4주 탄수화물 비중이 **{pct}%**예요.",
    "all_protein_light": "최근 4주 단백질 비중이 **{pct}%**로 낮아요.",
    "all_protein_trend_up": "단백질 목표 달성일이 **{before}일→{after}일**로 늘었어요.",
    "all_protein_trend_down": "단백질 목표 달성일이 **{before}일→{after}일**로 줄었어요.",
    "all_frequent_menu": "4주간 {slot_ko} 1위 메뉴는 **{food}**({count}회)예요.",
    "all_repeated_foods": "4주간 **{food1}·{food2}** 비중이 높아요.",
    "all_good": "최근 4주 **{days}일** 기록, 흐름이 좋아요.",
    # 전체 — 다음 할 일(AI 가 실패했을 때) (#2254)
    "all_few_hint": "7일이 넘으면 흐름을 짚어 드릴게요.",
    "tip_carb": "밥 양을 줄이고 반찬을 늘려 봐요.",
    "tip_swap": "곁들임 반찬만 바꿔 봐요.",
    "tip_variety": "생선·두부를 주 2회 더해요.",
}

#: 모든 키. 앱의 번역 테스트가 이 목록을 빠짐없이 그리는지 본다.
KEYS: tuple[str, ...] = tuple(_KO)


def _ko_fields(params: dict[str, str | int]) -> dict[str, str | int]:
    fields: dict[str, str | int] = dict(params)
    if "slot" in params:
        fields["slot_ko"] = SLOT_LABELS_KO.get(str(params["slot"]), str(params["slot"]))
    if "scope" in params:
        fields["scope_ko"] = SCOPE_LABELS_KO[str(params["scope"])]
    if "reason" in params:
        fields["reason_ko"] = REASON_KO[str(params["reason"])]
    return fields


@dataclass(frozen=True)
class Line:
    """조언 한 문장 — 키·값, 또는 키 없이 받은 문장(AI)."""

    key: str | None
    params: dict[str, str | int] = field(default_factory=dict)
    #: 키가 없을 때의 문장(AI 가 만든 것).
    raw: str = ""

    @property
    def text(self) -> str:
        """한국어 문장(`**` 표시 포함). AI 문장이면 받은 그대로다."""
        if self.key is None:
            return self.raw
        return _KO[self.key].format(**_ko_fields(self.params))


def line(key: str, **params: str | int) -> Line:
    if key not in _KO:
        raise KeyError(f"모르는 조언 키: {key}")
    return Line(key=key, params=params)


def ai_line(text: str) -> Line:
    return Line(key=None, raw=text)


def plain(text: str) -> str:
    """굵게 표시(`**`)를 뗀 문장."""
    return text.replace("**", "")


def message(analysis: Line, action: Line | None) -> str:
    """옛 앱이 읽는 한국어 평문 — 두 문장을 잇는다."""
    parts = [analysis.text]
    if action is not None and action.text:
        parts.append(action.text)
    return plain(" ".join(parts))
