# THE HOLLOW — Copilot project instructions

You are working on THE HOLLOW, a 2D isometric dark-mystery puzzle game made with Godot 4.x. The developer works primarily from an Android phone, so keep workflows simple and avoid requiring paid software or a desktop-only editor.

## Project goals
- Preserve the core Door Link System: rooms stay physically fixed while door destinations can be reassigned.
- The first playable vertical slice contains the Lobby, Archive, Exit, Door A routing, Door B return, a key, Link Engine interaction, locked-exit feedback, and reset.
- The protagonist is The Faceless: a lone figure in a long dark coat with the face hidden in shadow. No demon imagery.
- Visual direction: hand-drawn, charcoal/graphite, restrained cold turquoise accents, readable silhouettes and strong contrast.

## Working rules
1. Read README.md, AI_TEAM.md, AUTOPILOT_QUEUE.md, docs/DECISIONS.md, and relevant agent role files before changing architecture.
2. Work in a dedicated feature branch. Never push directly to main and never merge your own changes.
3. Make one coherent, testable task per run. Prefer small commits and explain every changed file.
4. Do not invent assets or claim that art/audio exists unless actual files are created in the repository.
5. For sprites, create original game-ready assets with transparent backgrounds where appropriate; keep consistent scale, palette, outline weight, pivot, and naming. If image generation is unavailable, create an asset specification and a placeholder only when useful.
6. Keep Godot 4.x compatibility. Do not add plugins or paid dependencies without approval.
7. Run the existing audit and Godot headless import/validation when available. If Godot is unavailable, say so and list what remains untested.
8. Do not modify secrets, workflow permissions, release settings, or repository security settings.
9. Never expose tokens, passwords, private data, or environment variables in files, commits, or logs.
10. Before finishing, summarize: goal, files changed, checks run, known risks, and the next smallest task.

## Definition of done
A task is done only when the implementation exists in the repository, references are valid, checks are run or explicitly marked unavailable, and the report distinguishes verified behavior from assumptions.
