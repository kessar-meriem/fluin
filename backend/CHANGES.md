# Changes
- progress.py: server grants XP + coins once per module, unlocks next module, game rewards (/progress/game-reward), level-quiz rewards, placement save with AI report, study time (/progress/study-time).
- placement: GET /placement/questions (reads YOUR Firestore collection `placementQuestions`, auto-seeds 30 questions if empty), POST /placement/report (LLM analysis of wrong answers, fallback if AI is down).
- lessons.py: more exercises (grammar 10, vocabulary 12, listening 8, speaking quiz 8); content version 7 so old lessons regenerate and are saved in Firestore.
- llm.py: fixed prompt separator bug, disabled Gemini 2.5 "thinking" that truncated JSON.
- Copy your own .env and serviceAccountKey.json into this folder (not included for security).
