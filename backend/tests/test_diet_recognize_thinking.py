"""식단 사진 인식의 사고 예산 — 응답 시간을 줄인다. DB 불필요.

Gemini 의 사고(thinking)가 인식 지연을 지배한다. 인식기는 설정
`RECOGNIZER_THINKING_BUDGET`(기본 0 = 사고 끄기)을 요청에 싣고, 모델이 그 값을
거부하면(400) 사고 설정 없이 한 번만 다시 부른다.
"""
from __future__ import annotations

import asyncio
from types import SimpleNamespace

import pytest

genai_errors = pytest.importorskip("google.genai.errors")

from app.core.config import get_settings  # noqa: E402
from app.services.recognizer.gemini import GeminiVisionRecognizer  # noqa: E402

_REPLY = (
    '{"foods": [{"name": "돌솥비빔밥", "amount": "1그릇", "calories_kcal": 600, '
    '"sodium_mg": 1200, "sugar_g": 8}], "coach_comment": "좋아요"}'
)


@pytest.fixture(autouse=True)
def _no_quota(monkeypatch):
    # 하루 상한(DB)은 이 시험의 관심사가 아니다.
    from app.services import ai_call_quota

    monkeypatch.setattr(ai_call_quota, "acquire", lambda *a, **k: None)
    # 다시 보내기는 별도 시험(test_diet_recognize_hedge.py)에서 본다.
    monkeypatch.setattr(get_settings(), "recognizer_hedge_after_seconds", 0.0)


def _ok():
    return SimpleNamespace(
        text=_REPLY,
        candidates=[SimpleNamespace(finish_reason=SimpleNamespace(name="STOP"))],
    )


def _recognizer(generate_content) -> GeminiVisionRecognizer:
    rec = GeminiVisionRecognizer.__new__(GeminiVisionRecognizer)
    rec._client = SimpleNamespace(models=SimpleNamespace(generate_content=generate_content))
    rec._model = "test-model"
    return rec


def _run(rec: GeminiVisionRecognizer):
    return asyncio.run(rec.recognize(b"\xff\xd8\xff", "image/jpeg"))


def test_default_request_turns_thinking_off(monkeypatch):
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", 0)
    configs: list = []

    def generate_content(*, model, contents, config):  # noqa: ARG001
        configs.append(config)
        return _ok()

    analysis = _run(_recognizer(generate_content))

    assert len(configs) == 1
    assert configs[0].thinking_config.thinking_budget == 0
    # 사고를 꺼도 JSON 응답·출력 상한은 그대로다.
    assert configs[0].response_mime_type == "application/json"
    assert configs[0].max_output_tokens > 0
    assert [f.name for f in analysis.foods] == ["돌솥비빔밥"]


def test_budget_follows_the_setting(monkeypatch):
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", 128)
    configs: list = []

    def generate_content(*, model, contents, config):  # noqa: ARG001
        configs.append(config)
        return _ok()

    _run(_recognizer(generate_content))

    assert configs[0].thinking_config.thinking_budget == 128


def test_negative_budget_sends_no_thinking_config(monkeypatch):
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", -1)
    configs: list = []

    def generate_content(*, model, contents, config):  # noqa: ARG001
        configs.append(config)
        return _ok()

    _run(_recognizer(generate_content))

    assert configs[0].thinking_config is None


def test_rejected_budget_retries_once_without_thinking(monkeypatch):
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", 0)
    configs: list = []

    def generate_content(*, model, contents, config):  # noqa: ARG001
        configs.append(config)
        if config.thinking_config is not None:
            raise genai_errors.ClientError(
                400, {"error": {"message": "thinking budget not supported"}}
            )
        return _ok()

    analysis = _run(_recognizer(generate_content))

    assert len(configs) == 2
    assert configs[0].thinking_config.thinking_budget == 0
    assert configs[1].thinking_config is None
    assert [f.name for f in analysis.foods] == ["돌솥비빔밥"]


def test_other_client_errors_are_not_retried(monkeypatch):
    monkeypatch.setattr(get_settings(), "recognizer_thinking_budget", 0)
    calls: list = []

    def generate_content(*, model, contents, config):  # noqa: ARG001
        calls.append(config)
        raise genai_errors.ClientError(429, {"error": {"message": "quota"}})

    with pytest.raises(genai_errors.ClientError):
        _run(_recognizer(generate_content))
    assert len(calls) == 1
