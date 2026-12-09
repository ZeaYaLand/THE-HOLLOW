# THE HOLLOW — AUTOPILOT QUEUE

This is the ordered work queue for the project roles in `AI_TEAM.md`. Tasks are intentionally small so changes can be reviewed and rolled back.

## Current milestone: make the first room loop feel like a game

### P0 — Stabilize the vertical slice
- [ ] Verify Door A routing to Archive and Exit.
- [ ] Verify Door B returns to Vestibule.
- [ ] Verify the key can only be collected once.
- [ ] Verify Exit remains locked until the key is found.
- [ ] Verify reset clears room, key, routing, and completion state.
- [ ] Add clear on-screen interaction feedback for every state change.

### P1 — Improve presentation without blocking gameplay
- [ ] Replace placeholder geometric room art with a consistent environment kit.
- [ ] Add an original Faceless idle and walk animation set.
- [ ] Add Link Engine visual states: inactive, selected, active.
- [ ] Add subtle transition feedback and ambient dust.
- [ ] Check contrast and touch-target size on a narrow phone screen.

### P2 — Expand the first chapter
- [ ] Design two additional rooms that introduce one new door-link rule.
- [ ] Add environmental clues and a three-level hint ladder.
- [ ] Add a checkpoint or safe reset point before the expanded puzzle.
- [ ] Add a short opening and ending beat without lengthy dialogue.

## One-hour production session

A one-hour session is a maximum work window, not a guarantee of generated output:
1. 0–5 min: Game Director selects one queue item and writes acceptance criteria.
2. 5–25 min: Code Agent or Level Designer implements the smallest safe change.
3. 25–40 min: Art/Sound role contributes only if usable original assets are available.
4. 40–52 min: QA Agent checks the change and records defects.
5. 52–60 min: Build Agent runs validation; report changed files and remaining work.

## Completion rule
A task can be checked off only when its output is committed and its acceptance criteria have evidence. A task requiring new artwork stays open until actual game-ready files are in the repository. Workflow timeout does not mean the queue was completed.

## Current automation boundary
GitHub Actions currently runs repository audits and Godot headless validation. It does not invoke a generative model. Genuine AI code/art production requires a configured model runner and credentials; no API key is stored in this repository.
