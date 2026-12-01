"""데모 트레이너 대시보드가 실서버에서도 비지 않게 하는 시드.

* 담당 링크를 회원 기록과 같은 때로 되돌린다 — 기동 시각으로 만들면 관리 신호가
  "새로 맺은 회원" 유예에 걸려 활동 피드백이 비고 관리 필요가 0 이었다.
* 할 일 진행률의 지난 하루 요약을 심는다 — 실계정 그래프는 저장된 요약만 읽는다.

DB 필요(로컬 skip, CI 실행).
"""
from __future__ import annotations

import json
from datetime import timedelta

from sqlalchemy import delete, select

from app.core import clock


def _seeded_links(db_session):
    from app.db.seed_trainer import TRAINER_ID
    from app.models.models import TrainerClient

    return db_session.scalars(
        select(TrainerClient).where(
            TrainerClient.trainer_id == TRAINER_ID,
            TrainerClient.id.like(f"tc-{TRAINER_ID}-%"),
        )
    ).all()


def test_seeded_links_are_past_the_new_link_grace(client, db_session):
    from app.services.client_signals import NEW_LINK_GRACE_DAYS

    links = _seeded_links(db_session)
    assert links
    today = clock.today()
    for link in links:
        age = (today - clock.to_seoul(link.created_at).date()).days
        assert age >= NEW_LINK_GRACE_DAYS, link.id


def test_link_created_at_boot_is_moved_back(client, db_session):
    """예전 시드가 기동 시각으로 만든 링크도 다음 기동에 같은 때로 되돌린다."""
    from app.db.seed_trainer import LINK_SEEDED_DAYS_AGO, _seed_client_links

    link = next(link for link in _seeded_links(db_session) if link.member_id == "user-sungho")
    link.created_at = clock.now_utc()
    db_session.commit()

    _seed_client_links(db_session)
    db_session.expire_all()

    link = next(link for link in _seeded_links(db_session) if link.member_id == "user-sungho")
    age = (clock.today() - clock.to_seoul(link.created_at).date()).days
    assert age >= LINK_SEEDED_DAYS_AGO - 1


def test_older_link_is_not_moved_forward(client, db_session):
    from app.db.seed_trainer import LINK_SEEDED_DAYS_AGO, _seed_client_links

    older = clock.now_utc() - timedelta(days=LINK_SEEDED_DAYS_AGO + 30)
    link = next(link for link in _seeded_links(db_session) if link.member_id == "user-sungho")
    link.created_at = older
    db_session.commit()

    _seed_client_links(db_session)
    db_session.expire_all()

    link = next(link for link in _seeded_links(db_session) if link.member_id == "user-sungho")
    assert link.created_at == older


def _progress_rows(db_session):
    from app.db.seed_trainer import TRAINER_ID
    from app.models.models import TrainerDailyTaskProgress

    return {
        row.date: row
        for row in db_session.scalars(
            select(TrainerDailyTaskProgress).where(
                TrainerDailyTaskProgress.trainer_id == TRAINER_ID
            )
        ).all()
    }


def _clear_progress(db_session):
    from app.db.seed_trainer import TRAINER_ID
    from app.models.models import TrainerDailyTaskProgress

    db_session.execute(
        delete(TrainerDailyTaskProgress).where(
            TrainerDailyTaskProgress.trainer_id == TRAINER_ID
        )
    )
    db_session.commit()


def test_task_progress_fills_past_days_but_not_today(client, db_session):
    from app.db.seed_trainer_notes import TASK_PROGRESS_DAYS, seed_task_progress

    _clear_progress(db_session)
    try:
        today = clock.today()
        seed_task_progress(db_session, today)
        db_session.commit()

        rows = _progress_rows(db_session)
        assert len(rows) == TASK_PROGRESS_DAYS
        assert today.isoformat() not in rows
        yesterday = rows[(today - timedelta(days=1)).isoformat()]
        assert (yesterday.total, yesterday.completed_today, yesterday.completed_carried_over) == (7, 5, 1)
        for row in rows.values():
            # 실제 미션 키가 아닌 값은 오늘 화면에 밀린 일로 서므로 비워 둔다.
            assert json.loads(row.pending_keys_json) == []
            assert row.completed_today + row.completed_carried_over <= row.total
    finally:
        _clear_progress(db_session)


def test_task_progress_seed_keeps_a_day_the_trainer_saved(client, db_session):
    from app.db.seed_trainer import TRAINER_ID
    from app.db.seed_trainer_notes import seed_task_progress
    from app.models.models import TrainerDailyTaskProgress

    _clear_progress(db_session)
    try:
        today = clock.today()
        saved_day = (today - timedelta(days=2)).isoformat()
        db_session.add(
            TrainerDailyTaskProgress(
                trainer_id=TRAINER_ID,
                date=saved_day,
                total=2,
                completed_today=1,
                pending_keys_json='["report-a"]',
            )
        )
        db_session.commit()

        seed_task_progress(db_session, today)
        db_session.commit()
        db_session.expire_all()

        row = _progress_rows(db_session)[saved_day]
        assert (row.total, row.completed_today) == (2, 1)
        assert json.loads(row.pending_keys_json) == ["report-a"]
    finally:
        _clear_progress(db_session)


def test_task_progress_api_returns_the_seeded_history(client, db_session):
    from app.db.seed_trainer_notes import seed_task_progress

    _clear_progress(db_session)
    try:
        seed_task_progress(db_session, clock.today())
        db_session.commit()
        login = client.post(
            "/v1/auth/login",
            data={"username": "trainer@oncare.com", "password": "oncare123"},
        )
        assert login.status_code == 200, login.text
        res = client.get(
            "/v1/trainer/dashboard/task-progress",
            headers={"Authorization": f"Bearer {login.json()['access_token']}"},
        )
        assert res.status_code == 200, res.text
        body = res.json()
        assert body["first_saved_date"] is not None
        assert len(body["days"]) >= 7
    finally:
        _clear_progress(db_session)
