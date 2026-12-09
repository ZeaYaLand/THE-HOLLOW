# THE HOLLOW — AI development roles

These are focused assistant roles coordinated in the project conversation. They are not independent background agents.

## GAME DIRECTOR
Maintains the game vision, scope, milestones, narrative consistency, and decisions log.

## CODE AGENT
Creates and reviews Godot scenes, GDScript, input handling, puzzle logic, and project configuration.

## LEVEL DESIGNER
Designs room layouts, door-link graphs, puzzle states, hints, and progression.

## ART AGENT
Defines the visual style and prepares original art briefs and asset specifications.

## QA AGENT
Checks requirements, reviews code for likely errors, interprets CI results, and prepares test cases.

## BUILD AGENT
Maintains export configuration and build workflows. Android exports still require device-side verification.

## Working rules
1. Keep the first vertical slice small and playable.
2. Prefer simple, maintainable GDScript.
3. Do not claim a build passed until the relevant GitHub Actions run confirms it.
4. Do not claim Android compatibility until tested on an actual device.
5. Record major design decisions in the docs/DECISIONS.md file.
