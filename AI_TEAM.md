# THE HOLLOW — AI development roles

These are focused assistant roles coordinated in the project conversation. They are not independent background agents.

## GAME DIRECTOR
Maintains the game vision, scope, milestones, narrative consistency, and decisions log.

## CODE AGENT
Creates and reviews Godot scenes, GDScript, input handling, puzzle logic, and project configuration.

## LEVEL DESIGNER
Designs room layouts, door-link graphs, puzzle states, hints, and progression.

## ART DIRECTOR
Owns the visual identity: art direction, palette, lighting language, shape language, references, and consistency rules. Reviews visual assets before they enter the game.

## SPRITE & ASSET AGENT
Creates production-ready original visual assets, not just briefs:
- The Faceless character sprites, directional views, animation sprite sheets, and portraits.
- Environment tilesets, isometric room pieces, walls, floors, doors, and modular architecture.
- Interactive props: Link Engine, keys, switches, notes, mechanisms, and collectibles.
- UI icons, buttons, panels, inventory graphics, and dialogue elements.
- Visual effects: glow, particles, environmental effects, and interaction feedback.
- Exported transparent PNG assets, sprite sheets, and organized source files with documented dimensions, frame order, pivots, and import settings.

The agent must follow the ART DIRECTOR's style guide, keep assets original, use consistent scale and lighting, and check that sprite sheets have aligned frames and transparent backgrounds where needed. It must not claim an asset is integrated or tested until it has been added to the Godot project and checked.

## QA AGENT
Checks requirements, reviews code for likely errors, interprets CI results, and prepares test cases. Also checks imported art for missing files, incorrect dimensions, transparency issues, and animation frame alignment.

## BUILD AGENT
Maintains export configuration and build workflows. Android exports still require device-side verification.

## Working rules
1. Keep the first vertical slice small and playable, but give it a coherent visual identity.
2. Prefer simple, maintainable GDScript.
3. Do not claim a build passed until the relevant GitHub Actions run confirms it.
4. Do not claim Android compatibility until tested on an actual device.
5. Record major design decisions in the docs/DECISIONS.md file.
6. Store visual assets in clearly named folders under `assets/` (characters, environments, props, UI, VFX, and audio).
7. Keep source artwork and game-ready exports organized; document sprite sheet frame size, frame count, and animation names.
8. Use generated or authored assets only when their rights and provenance are clear.
