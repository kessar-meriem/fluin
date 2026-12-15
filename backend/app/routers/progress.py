"""Authenticated, server-side learner progress, rewards (XP + coins) and assessment history.

Single source of truth for:
  * module completion / unit completion (unlocking the next module)
  * XP and coins (granted once, the first time a module / level quiz is passed)
  * game rewards
  * placement result (+ AI report)
  * study time (the app sends foreground time every ~30 s to /progress/study-time)
"""
from __future__ import annotations

import json
import re
from typing import Literal, Optional

from fastapi import APIRouter, Depends, HTTPException
from firebase_admin import firestore
from pydantic import BaseModel, Field, field_validator

from ..auth import current_user
from ..lessons import _assert_learning_access
from ..schemas import PlacementAnswer
from ..services import placement_report
from ..services.lesson_store import db as firestore_db

router = APIRouter(prefix="/progress", tags=["progress"])

# ── Reward rules ────────────────────────────────────────────────────────────────
XP_PER_CORRECT = 10
PERFECT_BONUS_XP = 20
COINS_PER_CORRECT = 2
PERFECT_BONUS_COINS = 10
LEVEL_QUIZ_XP = 50
LEVEL_QUIZ_COINS = 25
GAME_XP = {"A1": 10, "A2": 15, "B1": 20, "B2": 25, "C1": 30, "C2": 40}
DAILY_GAME_REWARD_LIMIT = 20  # rewarded game wins per day (anti-farming)

_DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")


def _check_date(value: str) -> str:
    if not _DATE_RE.match(value):
        raise ValueError("local_date must be YYYY-MM-DD")
    return value


# ── Requests ────────────────────────────────────────────────────────────────────
class ModuleAttemptRequest(BaseModel):
    level: Literal["A1", "A2", "B1", "B2", "C1", "C2"]
    unit_id: str = Field(min_length=1, max_length=150)
    module_id: str = Field(min_length=1, max_length=150)
    score: int = Field(ge=0)
    total: int = Field(gt=0)
    duration_seconds: int = Field(default=0, ge=0, le=86400)
    local_date: str = Field(min_length=10, max_length=10)

    @field_validator("unit_id", "module_id")
    @classmethod
    def safe_id(cls, value: str) -> str:
        value = value.strip()
        if not value or "/" in value or value in {".", ".."}:
            raise ValueError("Invalid Firestore document ID")
        return value

    @field_validator("local_date")
    @classmethod
    def valid_date(cls, value: str) -> str:
        return _check_date(value)


class LevelQuizRequest(BaseModel):
    level: Literal["A1", "A2", "B1", "B2", "C1", "C2"]
    score: int = Field(ge=0)
    total: int = Field(gt=0)
    duration_seconds: int = Field(default=0, ge=0, le=86400)
    local_date: str = Field(min_length=10, max_length=10)

    @field_validator("local_date")
    @classmethod
    def valid_date(cls, value: str) -> str:
        return _check_date(value)


class StudyTimeRequest(BaseModel):
    duration_seconds: int = Field(gt=0, le=86400)
    local_date: str = Field(min_length=10, max_length=10)

    @field_validator("local_date")
    @classmethod
    def valid_date(cls, value: str) -> str:
        return _check_date(value)


class GameRewardRequest(BaseModel):
    game: Literal["word_search", "balloon", "card_match"]
    level: Literal["A1", "A2", "B1", "B2", "C1", "C2"]
    duration_seconds: int = Field(default=0, ge=0, le=86400)
    local_date: str = Field(min_length=10, max_length=10)

    @field_validator("local_date")
    @classmethod
    def valid_date(cls, value: str) -> str:
        return _check_date(value)


class PlacementSubmission(BaseModel):
    answers: list[PlacementAnswer] = Field(min_length=1)
    report: Optional[dict] = None


# ── Helpers ─────────────────────────────────────────────────────────────────────
def _record_study_time(database, uid: str, seconds: int, local_date: str) -> int:
    """Add seconds to today's total. Returns the new total (seconds)."""
    if seconds <= 0:
        return 0
    user_ref = database.collection("users").document(uid)
    day_ref = user_ref.collection("dailyStudy").document(local_date)

    @firestore.transactional
    def apply_daily_total(transaction):
        day_snapshot = day_ref.get(transaction=transaction)
        previous = (day_snapshot.to_dict() or {}).get("seconds", 0)
        try:
            previous = int(previous)
        except (TypeError, ValueError):
            previous = 0
        total_seconds = previous + seconds
        transaction.set(day_ref, {
            "date": local_date,
            "seconds": total_seconds,
            "updatedAt": firestore.SERVER_TIMESTAMP,
        }, merge=True)
        transaction.set(user_ref, {
            "todaySeconds": total_seconds,
            "todayMinutes": total_seconds // 60,
            "todayDate": local_date,
            "updatedAt": firestore.SERVER_TIMESTAMP,
        }, merge=True)
        return total_seconds

    return apply_daily_total(database.transaction())


def _module_rewards(score: int, total: int) -> tuple[int, int]:
    perfect = score >= total
    xp = score * XP_PER_CORRECT + (PERFECT_BONUS_XP if perfect else 0)
    coins = score * COINS_PER_CORRECT + (PERFECT_BONUS_COINS if perfect else 0)
    return min(xp, 300), min(coins, 100)


def _commit_module_pass(database, user_ref, key: str, score: int, total: int):
    """Atomically mark the module completed and grant XP/coins the first time only."""

    @firestore.transactional
    def run(transaction):
        snapshot = user_ref.get(transaction=transaction)
        profile = snapshot.to_dict() or {}
        completed = set(profile.get("completedModules") or [])
        first_time = key not in completed
        xp, coins = _module_rewards(score, total) if first_time else (0, 0)
        update = {
            "completedModules": firestore.ArrayUnion([key]),
            "updatedAt": firestore.SERVER_TIMESTAMP,
        }
        if xp:
            update["xp"] = firestore.Increment(xp)
        if coins:
            update["coins"] = firestore.Increment(coins)
        transaction.set(user_ref, update, merge=True)
        completed.add(key)
        return first_time, xp, coins, completed

    return run(database.transaction())


# ── Endpoints ───────────────────────────────────────────────────────────────────
@router.post("/module-attempt")
def record_module_attempt(req: ModuleAttemptRequest, user=Depends(current_user)):
    uid = user["uid"]
    database = firestore_db()
    _assert_learning_access(database, uid, req.level, req.unit_id, req.module_id)

    if req.score > req.total:
        raise HTTPException(status_code=400, detail="Score cannot exceed total questions.")

    module_snapshot = (
        database.collection("levels").document(req.level)
        .collection("units").document(req.unit_id)
        .collection("modules").document(req.module_id).get()
    )
    module_data = module_snapshot.to_dict() or {}
    module_type = str(module_data.get("type") or "").lower()
    threshold = 100 if module_type in {"speaking", "shadowing"} else 60
    percentage = round(req.score * 100 / req.total)
    passed = (req.score / req.total * 100) >= threshold

    user_ref = database.collection("users").document(uid)
    attempt_ref = user_ref.collection("moduleAttempts").document()
    attempt_ref.set({
        "level": req.level,
        "unitId": req.unit_id,
        "moduleId": req.module_id,
        "moduleType": module_type,
        "moduleTitle": str(module_data.get("title") or req.module_id),
        "score": req.score,
        "total": req.total,
        "percentage": percentage,
        "passed": passed,
        "durationSeconds": req.duration_seconds,
        "completedAt": firestore.SERVER_TIMESTAMP,
    })
    # NOTE: study time is NOT added here any more. The app's foreground timer is the single
    # source of study time (adding the exercise duration too counted the same minutes twice).

    first_time, xp, coins = False, 0, 0
    if passed:
        key = f"{req.level}/{req.unit_id}/{req.module_id}"
        first_time, xp, coins, completed = _commit_module_pass(
            database, user_ref, key, req.score, req.total
        )

        unit_ref = (
            database.collection("levels").document(req.level)
            .collection("units").document(req.unit_id)
        )
        module_docs = list(unit_ref.collection("modules").stream())
        if module_docs and all(
            f"{req.level}/{req.unit_id}/{doc.id}" in completed for doc in module_docs
        ):
            user_ref.set({
                "completedUnits": firestore.ArrayUnion([f"{req.level}/{req.unit_id}"]),
                "updatedAt": firestore.SERVER_TIMESTAMP,
            }, merge=True)

    return {
        "passed": passed,
        "percentage": percentage,
        "threshold": threshold,
        "attempt_id": attempt_ref.id,
        "first_time": first_time,
        "xp_earned": xp,
        "coins_earned": coins,
    }


@router.post("/level-quiz")
def record_level_quiz(req: LevelQuizRequest, user=Depends(current_user)):
    uid = user["uid"]
    database = firestore_db()
    user_ref = database.collection("users").document(uid)

    # A final quiz is accepted only after every module in this level is complete.
    units = list(
        database.collection("levels").document(req.level)
        .collection("units").stream()
    )
    profile = user_ref.get().to_dict() or {}
    completed_modules = set(profile.get("completedModules") or [])
    if not units:
        raise HTTPException(status_code=404, detail="No units found for this level.")
    for unit in units:
        modules = list(unit.reference.collection("modules").stream())
        if not modules or any(
            f"{req.level}/{unit.id}/{module_doc.id}" not in completed_modules
            for module_doc in modules
        ):
            raise HTTPException(
                status_code=403,
                detail="Complete every module in this level before taking its final quiz.",
            )

    if req.score > req.total:
        raise HTTPException(status_code=400, detail="Score cannot exceed total questions.")
    percentage = round(req.score * 100 / req.total)
    passed = req.score / req.total >= 0.7
    attempt_ref = user_ref.collection("levelQuizAttempts").document()
    attempt_ref.set({
        "level": req.level,
        "score": req.score,
        "total": req.total,
        "percentage": percentage,
        "passed": passed,
        "durationSeconds": req.duration_seconds,
        "completedAt": firestore.SERVER_TIMESTAMP,
    })

    already = {str(v).upper() for v in (profile.get("completedLevelQuizzes") or [])}
    first_time = passed and req.level not in already
    xp = LEVEL_QUIZ_XP if first_time else 0
    coins = LEVEL_QUIZ_COINS if first_time else 0

    update: dict = {
        "levelQuizResults": {
            req.level: {
                "score": req.score,
                "total": req.total,
                "percentage": percentage,
                "completedAt": firestore.SERVER_TIMESTAMP,
            }
        },
        "updatedAt": firestore.SERVER_TIMESTAMP,
    }
    if passed:
        update["completedLevelQuizzes"] = firestore.ArrayUnion([req.level])
    if xp:
        update["xp"] = firestore.Increment(xp)
    if coins:
        update["coins"] = firestore.Increment(coins)
    user_ref.set(update, merge=True)

    return {
        "passed": passed,
        "percentage": percentage,
        "threshold": 70,
        "attempt_id": attempt_ref.id,
        "first_time": first_time,
        "xp_earned": xp,
        "coins_earned": coins,
    }


@router.post("/game-reward")
def record_game_reward(req: GameRewardRequest, user=Depends(current_user)):
    """A game was won: grant XP + coins (amount decided here, never by the client)."""
    uid = user["uid"]
    database = firestore_db()
    user_ref = database.collection("users").document(uid)
    results = user_ref.collection("gameResults")

    today = list(results.where("localDate", "==", req.local_date).stream())
    xp = GAME_XP.get(req.level, 10)
    coins = max(1, xp // 2)
    rewarded = len(today) < DAILY_GAME_REWARD_LIMIT
    if not rewarded:
        xp, coins = 0, 0

    results.document().set({
        "game": req.game,
        "level": req.level,
        "xp": xp,
        "coins": coins,
        "durationSeconds": req.duration_seconds,
        "localDate": req.local_date,
        "completedAt": firestore.SERVER_TIMESTAMP,
    })
    if xp or coins:
        user_ref.set({
            "xp": firestore.Increment(xp),
            "coins": firestore.Increment(coins),
            "updatedAt": firestore.SERVER_TIMESTAMP,
        }, merge=True)
    return {"rewarded": rewarded, "xp_earned": xp, "coins_earned": coins}


@router.post("/placement")
def record_placement(req: PlacementSubmission, user=Depends(current_user)):
    uid = user["uid"]
    reached = placement_report.compute_level(req.answers)
    correct = sum(1 for answer in req.answers if answer.correct)
    score = round(100 * correct / len(req.answers))

    database = firestore_db()
    user_ref = database.collection("users").document(uid)
    profile = user_ref.get().to_dict() or {}
    first_time = not profile.get("placementCompleted")
    xp = correct * XP_PER_CORRECT if first_time else 0
    coins = correct * COINS_PER_CORRECT if first_time else 0

    attempt_ref = user_ref.collection("placementAttempts").document()
    result = {
        "level": reached,
        "score": score,
        "total": len(req.answers),
        "answers": [answer.model_dump() for answer in req.answers],
        "completedAt": firestore.SERVER_TIMESTAMP,
    }
    report = req.report if isinstance(req.report, dict) else None
    if report is not None and len(json.dumps(report, ensure_ascii=False, default=str)) > 60000:
        report = None
    if report is not None:
        result["report"] = report
    attempt_ref.set(result)

    update: dict = {
        "level": reached,
        "placementCompleted": True,
        "placementResult": {
            "level": reached,
            "score": score,
            "total": len(req.answers),
            "completedAt": firestore.SERVER_TIMESTAMP,
        },
        "updatedAt": firestore.SERVER_TIMESTAMP,
    }
    if report is not None:
        update["placementReport"] = report
    if xp:
        update["xp"] = firestore.Increment(xp)
    if coins:
        update["coins"] = firestore.Increment(coins)
    user_ref.set(update, merge=True)
    return {
        "level": reached,
        "score": score,
        "attempt_id": attempt_ref.id,
        "xp_earned": xp,
        "coins_earned": coins,
    }


@router.post("/study-time")
def record_study_time(req: StudyTimeRequest, user=Depends(current_user)):
    database = firestore_db()
    total = _record_study_time(database, user["uid"], req.duration_seconds, req.local_date)
    return {"recorded": True, "duration_seconds": req.duration_seconds, "today_seconds": total}
