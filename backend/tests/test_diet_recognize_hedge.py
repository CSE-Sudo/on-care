"""식단 사진 인식 — 늦으면 한 번 더 보내 먼저 온 답을 쓴다. DB 불필요.

같은 요청이 가끔 서버 쪽 사정으로 18~20초 걸린다. 인식기는
`RECOGNIZER_HEDGE_AFTER_SECONDS` 안에 답이 없으면 같은 요청을 한 번 더 보내고 먼저
끝난 성공 응답을 쓴다. 다시 보내는 것도 하루 상한에 세고, 상한에 걸리면 첫 요청을
기다린다.
"""
from __future__ import annotations

import asyncio
import threading
from types import SimpleNamespace

import pytest

pytest.importorskip("google.genai")

from app.core.config import get_settings  # noqa: E402
from app.services import ai_call_quota  # noqa: E402
from app.services.recognizer.gemini import GeminiVisionRecognizer  # noqa: E402

HEDGE = 0.05


def _reply(name: str):
    return SimpleNamespace(
        text='{"foods": [{"name": "%s", "calories": 500}], "coach_comment": ""}' % name,
        candidates=[SimpleNamespace(finish_reason=SimpleNamespace(name="STOP"))],
    )


@pytest.fixture
def quota(monkeypatch):
    calls: list[str] = []
    monkeypatch.setattr(ai_call_quota, "acquire", lambda feature, **k: calls.append(feature))
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", 0)
    monkeypatch.setattr(get_settings(), "recognizer_hedge_after_seconds", HEDGE)
    return calls


def _recognizer(generate_content) -> GeminiVisionRecognizer:
    rec = GeminiVisionRecognizer.__new__(GeminiVisionRecognizer)
    rec._client = SimpleNamespace(models=SimpleNamespace(generate_content=generate_content))
    rec._model = "test-model"
    return rec


def _run(rec: GeminiVisionRecognizer):
    return asyncio.run(rec.recognize(b"\xff\xd8\xff", "image/jpeg"))


class Script:
    """n 번째 호출이 어떻게 굴지 정한다. 느린 호출은 `release` 될 때까지 막힌다."""

    def __init__(self, *steps):
        self.steps = list(steps)
        self.calls = 0
        self.release = threading.Event()
        self.lock = threading.Lock()

    def __call__(self, *, model, contents, config):  # noqa: ARG002
        with self.lock:
            step = self.steps[self.calls]
            self.calls += 1
        kind, name = step
        if kind == "slow":
            self.release.wait(5)
            return _reply(name)
        if kind == "slow_fail":
            self.release.wait(5)
            raise RuntimeError(name)
        if kind == "fail":
            raise RuntimeError(name)
        return _reply(name)


def test_fast_reply_is_not_resent(quota):
    script = Script(("ok", "첫 요청"))

    analysis = _run(_recognizer(script))

    assert script.calls == 1
    assert len(quota) == 1
    assert [f.name for f in analysis.foods] == ["첫 요청"]


def test_slow_reply_is_resent_and_the_first_answer_wins(quota):
    script = Script(("slow", "늦은 첫 요청"), ("ok", "다시 보낸 요청"))
    # 진 쪽 스레드는 답이 고른 뒤에 풀어 준다(asyncio.run 이 끝날 때 스레드를 기다린다).
    threading.Timer(HEDGE * 4, script.release.set).start()
    analysis = _run(_recognizer(script))

    assert script.calls == 2
    # 다시 보낸 것도 모델 호출이라 하루 상한에 한 번 더 센다.
    assert quota == [ai_call_quota.FEATURE_DIET_PHOTO] * 2
    assert [f.name for f in analysis.foods] == ["다시 보낸 요청"]


def test_fast_failure_is_raised_without_resending(quota):
    script = Script(("fail", "첫 요청 실패"))

    with pytest.raises(RuntimeError, match="첫 요청 실패"):
        _run(_recognizer(script))
    assert script.calls == 1


def test_resent_request_covers_a_slow_failure(quota):
    script = Script(("slow_fail", "첫 요청 실패"), ("slow", "다시 보낸 요청"))

    threading.Timer(HEDGE * 4, script.release.set).start()
    analysis = _run(_recognizer(script))

    assert script.calls == 2
    assert [f.name for f in analysis.foods] == ["다시 보낸 요청"]


def test_both_failing_raises_the_first_error(quota):
    script = Script(("slow_fail", "첫 요청 실패"), ("fail", "다시 보낸 요청 실패"))

    threading.Timer(HEDGE * 4, script.release.set).start()
    with pytest.raises(RuntimeError, match="첫 요청 실패"):
        _run(_recognizer(script))
    assert script.calls == 2


def test_capacity_reached_waits_for_the_first_request(monkeypatch, quota):
    def acquire(feature, **k):
        quota.append(feature)
        if len(quota) > 1:
            raise ai_call_quota.AiCapacityReached(60)

    monkeypatch.setattr(ai_call_quota, "acquire", acquire)
    script = Script(("slow", "늦은 첫 요청"))

    threading.Timer(HEDGE * 4, script.release.set).start()
    analysis = _run(_recognizer(script))

    assert script.calls == 1
    assert [f.name for f in analysis.foods] == ["늦은 첫 요청"]


def test_zero_disables_resending(monkeypatch, quota):
    monkeypatch.setattr(get_settings(), "recognizer_hedge_after_seconds", 0.0)
    script = Script(("slow", "늦은 첫 요청"))

    threading.Timer(HEDGE * 4, script.release.set).start()
    analysis = _run(_recognizer(script))

    assert script.calls == 1
    assert [f.name for f in analysis.foods] == ["늦은 첫 요청"]
