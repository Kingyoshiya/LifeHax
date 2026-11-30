# LifeHax

Cheat codes for real life.

A private self-improvement app for one person, styled as a dark "system" HUD.

- **Setup scan**: 6 stages (Focus, Body, Goals, Rest, Class, Pace), about 22 questions. Each stage unlocks with scan XP.
  The answers build a plan: daily quests, missions with steps, sleep and wake targets, and a class. Claude can rewrite the plan if you ask it to.
- **XP and ranks**: quests, mood check-ins and log entries earn XP; clearing every quest gives a bonus. Ranks run Bronze V to Diamond I.

- **Quests** (today): check off daily habits (with streaks), rate mood and energy, write a short journal entry. Use the arrows to fill in past days.
- **Missions**: long-term goals broken into steps, with progress bars.
- **Train**: personal calories and macros (from height, weight, age, activity and goal), daily weigh-ins with weekly-average feedback, a workout program with the next session's exercises, and the muscle-by-muscle exercise library from the Training Codex.
- **Log**: every past entry, newest first.
- **Status**: rank, attributes (STR/VIT/INT/WIL/CHA/SPI), 12-week habit heatmap, 30-day rate per habit, mood and energy trend.

## How it runs

`index.html` is the whole app. It runs in two places:

- **Hosted for you and your friends:** GitHub Pages serves it, people sign in with Google or email
  (Firebase Authentication), and each person's data is stored privately in Firestore under
  `users/<their id>/data`. It works on any device they sign in on. Setup steps: [SETUP.md](SETUP.md).
- **As a private claude.ai artifact:** data is saved to the owner's claude.ai account instead.

Files: `firebase-config.js` (Firebase web settings), `firestore.rules` (privacy rules),
`scripts/build.sh` (wraps the page for hosting), `.github/workflows/pages.yml` (deploys on push to `main`).
