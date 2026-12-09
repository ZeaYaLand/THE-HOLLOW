# THE HOLLOW — AUTOPILOT

## What is installed

The repository now has a repeatable GitHub Actions production-check workflow:
- Runs on pushes and pull requests to `main`.
- Can be started manually from the Actions tab with **THE HOLLOW Autopilot**.
- Audits the project structure, scene references, documentation, and asset inventory.
- Imports and launches the project with Godot 4.5.1 in headless mode.
- Uploads a Markdown report as a workflow artifact.

The workflow has a 60-minute safety timeout. The timeout is a maximum runtime, not a promise that an agent will spend a full hour generating content.

## Agent roles

The project roles remain:
1. Game Director — scope, priorities, and decisions.
2. Code Agent — Godot scenes and GDScript.
3. Level Designer — room graph, puzzles, progression, hints.
4. Art Director — visual consistency and approvals.
5. Sprite & Asset Agent — source art, sprite sheets, exports, metadata, integration.
6. QA Agent — automated and manual test plans.
7. Build Agent — export and packaging.

These are role specifications, not independent background workers. The GitHub workflow currently performs deterministic audits and Godot validation; it does not call a generative model and does not invent code or artwork.

## How to start it from Android

1. Open the repository on GitHub.
2. Open **Actions**.
3. Select **THE HOLLOW Autopilot**.
4. Tap **Run workflow**.
5. Open the resulting run to see each step.
6. Download the `the-hollow-autopilot-report` artifact after the run.

## Enabling genuine AI coding later

A generative agent needs a model provider and credentials. If one is added, store its key only in GitHub Actions Secrets and grant the workflow the minimum permissions required. Never paste a key into source files, commits, chat logs, or public issues.

No paid model, API key, or external agent has been configured by this change. Therefore, do not describe this workflow as an autonomous AI developer. It is the free validation and orchestration foundation.

## Current limitations

- Image generation is not part of this workflow.
- No new sprite artwork is created by the audit script.
- Godot headless checks do not prove Android export or touch-input compatibility.
- Android testing remains a device-side task.
- Review all generated changes before merging them into the main branch.
