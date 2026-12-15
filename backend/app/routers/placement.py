from typing import Optional

from fastapi import APIRouter, Depends
from pydantic import BaseModel, Field

from ..auth import current_user
from ..schemas import PlacementAnswer, PlacementResult
from ..services import placement_report

router = APIRouter(prefix="/placement", tags=["placement"])


@router.post("/evaluate", response_model=PlacementResult)
async def evaluate(answers: list[PlacementAnswer], user=Depends(current_user)):
    """Niveau = le plus haut palier réussi à ≥ 60 % (en partant de A1, on s'arrête au premier échec)."""
    reached = placement_report.compute_level(answers)
    score = round(100 * sum(a.correct for a in answers) / max(len(answers), 1))
    return PlacementResult(level=reached, score=score)


class PlacementReportRequest(BaseModel):
    answers: list[PlacementAnswer] = Field(min_length=1)
    language: str = Field(default="fr", max_length=5)


@router.post("/report")
def report(req: PlacementReportRequest, user=Depends(current_user)):
    """Full LLM analysis of the placement test (wrong answers, strengths, study plan).

    Plain `def` so FastAPI runs the blocking LLM call in a worker thread.
    """
    return placement_report.build_report(req.answers, req.language.lower()[:2])


# ── Placement questions live in Firestore (collection `placementQuestions`) ─────
import json
from pathlib import Path

from firebase_admin import firestore

from ..services.lesson_store import db as firestore_db

_SEED_FILE = Path(__file__).resolve().parent.parent / "data" / "placement_questions.json"


def seed_placement_questions(database, overwrite: bool = False) -> int:
    """Upload the built-in questions to Firestore (only when empty, unless overwrite)."""
    collection = database.collection("placementQuestions")
    if not overwrite and any(True for _ in collection.limit(1).stream()):
        return 0
    items = json.loads(_SEED_FILE.read_text(encoding="utf-8"))
    batch = database.batch()
    for item in items:
        batch.set(collection.document(item["id"]), {**item, "updatedAt": firestore.SERVER_TIMESTAMP})
    batch.commit()
    return len(items)


@router.get("/questions")
def questions(user=Depends(current_user)):
    """Questions are read from YOUR Firestore. First call seeds them if the collection is empty;
    afterwards you can add/edit questions directly in the Firebase console."""
    database = firestore_db()
    seed_placement_questions(database)
    docs = [d.to_dict() or {} for d in database.collection("placementQuestions").stream()]
    out = []
    for d in docs:
        options = d.get("options")
        index = d.get("answerIndex")
        if (
            d.get("id") and d.get("level") in ("A1", "A2", "B1", "B2", "C1") and d.get("prompt")
            and isinstance(options, list) and len(options) >= 2
            and isinstance(index, int) and 0 <= index < len(options)
        ):
            out.append({
                "id": str(d["id"]), "level": d["level"], "prompt": str(d["prompt"]),
                "options": [str(o) for o in options], "answerIndex": index,
                "topic": str(d.get("topic") or ""), "order": int(d.get("order") or 0),
            })
    levels = ["A1", "A2", "B1", "B2", "C1"]
    out.sort(key=lambda q: (levels.index(q["level"]), q["order"]))
    return {"questions": out}
