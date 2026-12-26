# Unit Leader: True or False

The site now runs a true or false game about the scout unit leader, in Arabic and English. Players enter only their name.

- 67 statements in `statements.json`. Each item is `[category, 1 = true / 0 = false, slide number (0 = none), statement_en, statement_ar, explanation_en, explanation_ar]`.
- It uses the same Supabase `players` table as Skills Quest. Its rows have `program = 'unit-leader-tf-3'` (change PROG in `index.html` to start a fresh leaderboard), with placeholders for phone, grade and section, and the leaderboard shows only those rows.

The notes below describe the earlier game, Skills Quest. Its page is in the git history and its questions are still in `questions.json`.

# Skills Quest

A quiz game in English and Arabic for students. It covers presentation skills and body language, leadership, volunteering and scouting, plus general knowledge.

- 300 questions in `questions.json`, built from `parts/p1.json` to `parts/p4.json` (75 per topic). Each item is `[category, question_en, options_en, question_ar, options_ar]`, and the correct option is always first. The game shuffles the options.
- Before playing, each player enters their name, phone, grade, section and program. Each player gets 15 random questions, a 20-second timer per question, bonus points for speed and streaks, and a leaderboard.
- `index.html` saves scores and contacts through the Claude artifacts `db` capability. Opened outside Claude, the game still runs, but nothing is saved.

Run locally: `python3 -m http.server` in this folder, then open http://localhost:8000.

## Saving sign-ups with Supabase

1. Create a project at supabase.com.
2. Open **SQL Editor → New query**, paste `supabase/schema.sql`, and click **Run**. This creates the `players` table and two functions: `submit_score` and `leaderboard`.
3. Open **Project Settings → API** (or **API Keys**) and copy the **Project URL** and the **anon / publishable** key into `config.js`. Never use the `service_role` / secret key.
4. Host the folder over https, for example with GitHub Pages: **Settings → Pages → Deploy from branch → main**.

How it works:
- When a player presses **Start**, their sign-up (name, phone, grade, section, program, language) is saved as a new row.
- When they finish, their score is added to that row. A score can only be saved once.
- The public key can only add rows. It can't read, change or delete them, and the leaderboard only shows names, classes and scores, never phone numbers.
- To see and export all sign-ups, open **Table Editor → players** in Supabase, then **Export → CSV**.

When `config.js` is empty, the game falls back to the Claude artifact database (inside Claude) or saves nothing.
