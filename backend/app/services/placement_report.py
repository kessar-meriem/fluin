"""Placement-test analysis: level computation + full learner report.

The report is written by the LLM from the learner's real answers (which questions were
missed, which option was chosen, the correct form, the grammar topic and CEFR level).
If the LLM is unavailable, a deterministic local report is returned so the learner
always gets a useful result.
"""
from __future__ import annotations

import json
from typing import Any

from . import llm

LEVELS = ["A1", "A2", "B1", "B2", "C1"]

LANGUAGE_NAMES = {
    "fr": "French", "en": "English", "ar": "Arabic", "de": "German", "es": "Spanish",
    "it": "Italian", "pt": "Portuguese", "ru": "Russian", "tr": "Turkish",
    "zh": "Chinese", "ja": "Japanese",
}


def compute_level(answers: list[Any]) -> str:
    """Highest consecutive CEFR level passed with >= 60 % (stops at the first failure)."""
    reached = "A1"
    for level in LEVELS:
        subset = [a for a in answers if a.level == level]
        if not subset:
            break
        if sum(1 for a in subset if a.correct) / len(subset) >= 0.6:
            reached = level
        else:
            break
    return reached


def level_breakdown(answers: list[Any]) -> list[dict]:
    rows = []
    for level in LEVELS:
        subset = [a for a in answers if a.level == level]
        if not subset:
            continue
        good = sum(1 for a in subset if a.correct)
        rows.append({
            "level": level,
            "correct": good,
            "total": len(subset),
            "percentage": round(100 * good / len(subset)),
        })
    return rows


def _topic(answer: Any) -> str:
    return (answer.topic or "").strip() or f"Niveau {answer.level}"


def local_report(answers: list[Any], level: str, language: str = "fr") -> dict:
    """Deterministic fallback report (no AI)."""
    total = len(answers) or 1
    correct = sum(1 for a in answers if a.correct)
    wrong = [a for a in answers if not a.correct]
    right = [a for a in answers if a.correct]
    fr = language == "fr"

    def tr(french: str, english: str) -> str:
        return french if fr else english

    strengths = [
        {"topic": _topic(a), "comment": tr("Notion bien maîtrisée.", "Well mastered.")}
        for a in right[:6]
    ]
    weaknesses = [
        {
            "topic": _topic(a),
            "comment": tr(
                f"À revoir : la bonne réponse était « {a.correct_answer or '?'} ».",
                f"To review: the correct answer was \"{a.correct_answer or '?'}\".",
            ),
            "priority": "high" if a.level in LEVELS[: LEVELS.index(level) + 1] else "medium",
        }
        for a in wrong[:8]
    ]
    mistakes = [
        {
            "question_id": a.question_id,
            "why_wrong": tr(
                f"Tu as choisi « {a.selected or '?'} » mais la forme correcte est « {a.correct_answer or '?'} ».",
                f"You chose \"{a.selected or '?'}\" but the correct form is \"{a.correct_answer or '?'}\".",
            ),
            "rule": _topic(a),
            "correct_form": a.correct_answer or "",
            "example": "",
            "tip": "",
        }
        for a in wrong
    ]
    plan = [
        {
            "title": tr(f"Réviser : {w['topic']}", f"Review: {w['topic']}"),
            "description": tr(
                "Fais les leçons de grammaire de ce thème puis refais les exercices.",
                "Do the grammar lessons on this topic, then redo the exercises.",
            ),
        }
        for w in weaknesses[:4]
    ] or [{
        "title": tr("Continue ton parcours", "Keep going"),
        "description": tr("Avance module après module chaque jour.", "Progress module by module every day."),
    }]
    return {
        "source": "local",
        "level": level,
        "score": round(100 * correct / total),
        "summary": tr(
            f"Tu as obtenu {correct}/{len(answers)} bonnes réponses. Ton niveau de départ est {level}.",
            f"You got {correct}/{len(answers)} correct answers. Your starting level is {level}.",
        ),
        "level_justification": tr(
            f"Le niveau {level} est le plus haut palier réussi à au moins 60 %.",
            f"{level} is the highest level passed with at least 60%.",
        ),
        "level_breakdown": level_breakdown(answers),
        "strengths": strengths,
        "weaknesses": weaknesses,
        "mistakes": mistakes,
        "study_plan": plan,
        "next_goals": [tr("Valider la première unité de ton niveau.", "Complete the first unit of your level.")],
        "encouragement": tr("Bravo d'avoir fait le test, c'est un excellent début !", "Well done for taking the test - a great start!"),
    }


_SYSTEM = """You are an expert English teacher and CEFR examiner writing a personal placement report
for ONE learner whose mother tongue is not necessarily English.

STRICT RULES:
- Base everything ONLY on the supplied test data. Never invent questions or answers.
- Never contradict the provided correct answer of a question.
- The final level is already computed ({level}); explain it, do not change it.
- Be precise, warm and encouraging. Explain WHY each wrong option is wrong (the grammar rule),
  and show the correct form in a new short example sentence.
- Group recurring problems (same topic) into weaknesses; list real strengths from correct answers.
- The study plan must be concrete (3 to 5 steps) and ordered by priority.
- Write all explanations in {language}. Keep English sentences/examples in English.
- Return ONLY one valid JSON object, no Markdown, with exactly this structure:
{{
  "summary": "3-4 sentences: overall performance and what it means",
  "level_justification": "why the learner is placed at {level}",
  "strengths": [{{"topic": "...", "comment": "..."}}],
  "weaknesses": [{{"topic": "...", "comment": "...", "priority": "high|medium|low"}}],
  "mistakes": [{{"question_id": "id from the data", "why_wrong": "...", "rule": "short rule name",
                "correct_form": "...", "example": "a new English example", "tip": "memory tip"}}],
  "study_plan": [{{"title": "...", "description": "..."}}],
  "next_goals": ["...", "..."],
  "encouragement": "1-2 motivating sentences"
}}
- "mistakes" must contain exactly one entry for EVERY wrong answer listed in the data."""


def _clean_list(value: Any, keys: tuple[str, ...], limit: int) -> list[dict]:
    out: list[dict] = []
    if not isinstance(value, list):
        return out
    for item in value[:limit]:
        if isinstance(item, dict):
            out.append({k: str(item.get(k) or "").strip() for k in keys})
    return out


def build_report(answers: list[Any], language: str = "fr") -> dict:
    """Return the full report. Never raises: falls back to the local report."""
    level = compute_level(answers)
    base = local_report(answers, level, language if language in ("fr", "en") else "en")
    wrong = [a for a in answers if not a.correct]

    data = {
        "computed_level": level,
        "per_level": level_breakdown(answers),
        "answers": [
            {
                "question_id": a.question_id,
                "cefr_level": a.level,
                "topic": a.topic,
                "question": a.prompt,
                "options": a.options,
                "learner_answer": a.selected,
                "correct_answer": a.correct_answer,
                "is_correct": a.correct,
            }
            for a in answers
        ],
    }
    system = _SYSTEM.format(level=level, language=LANGUAGE_NAMES.get(language, "French"))
    try:
        raw = llm.ask_json(
            system=system,
            user="PLACEMENT TEST DATA:\n" + json.dumps(data, ensure_ascii=False),
            max_tokens=7000,
            temperature=0.4,
        )
    except Exception:  # noqa: BLE001 - the learner must always get a report
        return base

    report = dict(base)
    report["source"] = "ai"
    for key in ("summary", "level_justification", "encouragement"):
        text = str(raw.get(key) or "").strip()
        if text:
            report[key] = text
    strengths = _clean_list(raw.get("strengths"), ("topic", "comment"), 8)
    weaknesses = _clean_list(raw.get("weaknesses"), ("topic", "comment", "priority"), 10)
    plan = _clean_list(raw.get("study_plan"), ("title", "description"), 6)
    if strengths:
        report["strengths"] = strengths
    if weaknesses:
        for item in weaknesses:
            if item["priority"] not in ("high", "medium", "low"):
                item["priority"] = "medium"
        report["weaknesses"] = weaknesses
    if plan:
        report["study_plan"] = plan
    goals = raw.get("next_goals")
    if isinstance(goals, list) and goals:
        report["next_goals"] = [str(g).strip() for g in goals[:5] if str(g).strip()]

    # One AI explanation per wrong answer; keep the local one if the AI skipped it.
    ai_mistakes = {
        str(m.get("question_id")): m
        for m in _clean_list(raw.get("mistakes"), ("question_id", "why_wrong", "rule", "correct_form", "example", "tip"), 60)
    }
    merged = []
    for fallback in base["mistakes"]:
        ai = ai_mistakes.get(fallback["question_id"])
        if ai and ai.get("why_wrong"):
            ai["correct_form"] = ai.get("correct_form") or fallback["correct_form"]
            merged.append(ai)
        else:
            merged.append(fallback)
    report["mistakes"] = merged
    return report
