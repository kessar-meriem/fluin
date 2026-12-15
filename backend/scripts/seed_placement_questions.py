"""Upload (or overwrite with --force) the placement questions in your Firebase.
Run from backend/:  python -m scripts.seed_placement_questions [--force]
"""
import sys

from app.routers.placement import seed_placement_questions
from app.services.lesson_store import db

if __name__ == "__main__":
    count = seed_placement_questions(db(), overwrite="--force" in sys.argv)
    print(f"{count} questions written to Firestore collection 'placementQuestions'." if count
          else "Collection already has questions (use --force to overwrite).")
