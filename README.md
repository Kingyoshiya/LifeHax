# Daily Ledger

A private self-improvement app for one person, styled as a dark "system" HUD.

- **Setup scan**: 6 stages (Focus, Body, Goals, Rest, Class, Pace), about 22 questions. Each stage unlocks with scan XP.
  The answers build a plan: daily quests, missions with steps, sleep and wake targets, and a class. Claude can rewrite the plan if you ask it to.
- **XP and ranks**: quests, mood check-ins and log entries earn XP; clearing every quest gives a bonus. Ranks run Bronze V to Diamond I.

- **Quests** (today): check off daily habits (with streaks), rate mood and energy, write a short journal entry. Use the arrows to fill in past days.
- **Missions**: long-term goals broken into steps, with progress bars.
- **Log**: every past entry, newest first.
- **Status**: rank, attributes (STR/VIT/INT/WIL/CHA/SPI), 12-week habit heatmap, 30-day rate per habit, mood and energy trend.

The app is a single file, `index.html`. It is published as a private claude.ai artifact, where data is
saved to the owner's private storage. Opened as a plain file, it saves to the browser's localStorage instead.
