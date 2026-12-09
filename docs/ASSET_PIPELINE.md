# THE HOLLOW — Visual Asset Pipeline

## Purpose
This document defines how original art is produced, organized, imported, and checked for the game.

## Folder structure
```
assets/
  characters/
    the_faceless/
      source/
      spritesheets/
      portraits/
  environments/
    tilesets/
    rooms/
    backgrounds/
  props/
  ui/
  vfx/
  audio/
```

## Initial production order
1. The Faceless: silhouette concept, idle sprite, walk cycle, interaction pose.
2. First environment kit: vestibule floor and walls, door frame, shadows, cold teal light.
3. Link Engine: closed, inactive, active, and interaction states.
4. Key and archive props.
5. UI kit: title treatment, room labels, interaction prompts, buttons, and inventory icon.
6. Visual effects: subtle glow, dust motes, door-link activation feedback.

## Asset requirements
- Use original designs consistent with the approved dark hand-painted/isometric direction.
- Keep transparent backgrounds for standalone sprites and props.
- Use consistent scale, light direction, outline/detail density, and pivot placement.
- Sprite sheets must use a documented frame size, frame count, animation name, and frame order.
- Prefer PNG for raster game assets. Keep editable/source artwork separately when available.
- Do not upscale tiny assets and present them as finished high-resolution artwork.
- Record intended Godot import settings and any required filtering/compression choices.

## Integration checklist
- [ ] Asset is present in the correct folder.
- [ ] File opens and has the expected dimensions.
- [ ] Transparency and edges look correct.
- [ ] Sprite sheet frames align and contain no accidental spacing/cropping.
- [ ] Godot imports the asset without errors.
- [ ] Asset is visible at the intended in-game scale.
- [ ] QA checks it on the target Android device when possible.

## Current status
The pipeline is defined. The listed assets have not yet been produced or integrated.
