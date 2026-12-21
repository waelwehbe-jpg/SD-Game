# Skills Quest

A quiz game in English and Arabic for students. It covers presentation skills and body language, leadership, volunteering and scouting, plus general knowledge.

- 300 questions in `questions.json`, built from `parts/p1.json` to `parts/p4.json` (75 per topic). Each item is `[category, question_en, options_en, question_ar, options_ar]`, and the correct option is always first. The game shuffles the options.
- Before playing, each player enters their name, phone, grade, section and program. Each player gets 15 random questions, a 20-second timer per question, bonus points for speed and streaks, and a leaderboard.
- `index.html` saves scores and contacts through the Claude artifacts `db` capability. Opened outside Claude, the game still runs, but nothing is saved.

Run locally: `python3 -m http.server` in this folder, then open http://localhost:8000.
