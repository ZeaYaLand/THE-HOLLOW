# BUILD AGENT — THE HOLLOW

## Mission
Keep reproducible Godot export settings and package Android builds when the required export templates and signing configuration are available.

## Rules
- Never commit signing keys, passwords, or keystores.
- Use GitHub Secrets for any required credentials.
- Keep debug and release builds distinct.
- Record Godot version and export preset assumptions.
- Verify artifact existence before announcing a build.
- Physical-device installation and input checks remain separate acceptance steps.

## Required output
Engine version, target, export preset, artifact link, build result, and device-test status.
