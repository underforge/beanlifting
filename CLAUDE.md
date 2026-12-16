# BeanLifting: notes for Claude

A static single-page gym app. GitHub Pages serves `main` at https://underforge.github.io/beanlifting/; a push to `main` goes live in about a minute. There is no build step.

## Design rules
- Beginner-friendly: plain labels and "Show/Hide" wording.
- Used on an Android phone with enlarged text, and an iPad. Keep layouts tolerant of large fonts and keep tap targets big.
- Personal settings (body weight, schedule) live in the user's Supabase data, never in this public repo.

## Files
- `index.html`: the whole app (HTML, CSS and JS in one file). Check that the script still parses before you push.
- `starter.js`: the 39-exercise starter library, loaded by the "Load starter program" button.
- `config.js`: Supabase URL and anon key. The anon key is public by design. Never add the service_role key.
- `setup.sql`: creates `public.beanlifting_docs(user_id, path, data jsonb, updated_at)` with row level security (own rows only) and realtime.
- `manifest.json`, `icon-*.png`: installable home-screen app.

## Data
Uses the document paths from the original claude.ai artifact version: `app/settings`, `app/data/ex/<id>`, `app/data/days/<yyyy-mm-dd>`, `app/data/weigh/<date>`. A small store in `index.html` (`doc` / `collection` / `onSnapshot` / `set` / `delete`) wraps Supabase. It stays current through realtime, plus a refetch on focus and every 5 minutes. Sign-in is email + password, with an emailed link as a fallback.

## Features
- Session rotation: Push+arms, then Pull+arms, then Legs+core, then Full body. Legs never fall the day before a run.
- Phases set the minutes per day and which days are gym days.
- Logged days keep their session type and length when the schedule changes.
- Double progression with per-set rep goals.
- Too hard / Feels right / Too easy buttons for calibration.
- Finished stations fold into a "Done today" list, and the page auto-scrolls to the next station.
- Equipment SVG drawings and how-to lines, each with its own toggle.
- A lighter week every 6 weeks.
- Add to Google Calendar links and a downloadable .ics file.

## Open items (as of 2026-12-15)
1. The user still has to run `setup.sql` in the Supabase SQL editor; the last check returned PGRST205 (table missing). Verify with:
   `curl "https://xugrwpahwhulgflmeoht.supabase.co/rest/v1/beanlifting_docs?select=path&limit=1" -H "apikey: <key from config.js>"`
   Expect 200 and `[]`.
2. The user still has to add `https://underforge.github.io/beanlifting/` to Supabase Auth → URL Configuration → Redirect URLs.
3. Not yet tested signed in. Next: sign in, Load starter program, log a set, and confirm it syncs between phone and iPad.
