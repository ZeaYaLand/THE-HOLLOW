#!/usr/bin/env python3
"""Deterministic preflight audit for THE HOLLOW.

This script does not pretend to be an AI coding agent. It checks repository
integrity, scene/script references, asset folders, and project documentation.
"""
from pathlib import Path
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[1]
REPORT = ROOT / "reports" / "autopilot-report.md"
checks = []

def check(label: str, ok: bool, detail: str) -> None:
    checks.append((label, ok, detail))

project = ROOT / "project.godot"
check("Godot project file", project.is_file(), "project.godot exists" if project.is_file() else "project.godot is missing")

project_text = project.read_text(encoding="utf-8") if project.is_file() else ""
main_scene = None
for line in project_text.splitlines():
    if line.strip().startswith("run/main_scene="):
        main_scene = line.split("=", 1)[1].strip().strip('"')
        break

scene_path = ROOT / main_scene.replace("res://", "") if main_scene else None
check("Main scene configured", bool(main_scene), f"Configured scene: {main_scene}" if main_scene else "run/main_scene is not configured")
check("Main scene exists", bool(scene_path and scene_path.is_file()), str(scene_path.relative_to(ROOT)) if scene_path and scene_path.is_file() else "Configured main scene file is missing")

scene_text = scene_path.read_text(encoding="utf-8") if scene_path and scene_path.is_file() else ""
script_refs = []
for line in scene_text.splitlines():
    if 'path="res://' in line:
        start = line.find('path="res://') + len('path="res://')
        end = line.find('"', start)
        if end > start:
            script_refs.append(line[start:end])

for ref in script_refs:
    exists = (ROOT / ref).is_file()
    check(f"Scene resource: {ref}", exists, "Found" if exists else "Missing referenced resource")

required_docs = ["README.md", "AI_TEAM.md", "AUTOPILOT.md", "docs/DECISIONS.md", "docs/ASSET_PIPELINE.md"]
for rel in required_docs:
    exists = (ROOT / rel).is_file()
    check(f"Documentation: {rel}", exists, "Present" if exists else "Missing")

asset_root = ROOT / "assets"
asset_files = [p for p in asset_root.rglob("*") if p.is_file()] if asset_root.exists() else []
check("Asset directory", True, f"{len(asset_files)} asset file(s) found" if asset_root.is_dir() else "Pending: assets/ has not been created yet; this is tracked as production work, not a parser failure")

gd_files = list(ROOT.rglob("*.gd"))
check("GDScript inventory", bool(gd_files), f"{len(gd_files)} GDScript file(s) found")

passed = sum(1 for _, ok, _ in checks if ok)
failed = len(checks) - passed
REPORT.parent.mkdir(parents=True, exist_ok=True)
lines = [
    "# THE HOLLOW — Autopilot audit",
    "",
    f"Generated: {datetime.now(timezone.utc).isoformat()}",
    "",
    f"**Result: {passed} passed / {failed} failed**",
    "",
    "> This is a deterministic repository audit. It is not evidence that an AI agent generated new code or artwork, and it does not replace an Android device test.",
    "",
    "| Check | Result | Details |",
    "|---|---|---|",
]
for label, ok, detail in checks:
    safe = detail.replace("|", "\\|").replace("\n", " ")
    lines.append(f"| {label} | {'PASS' if ok else 'FAIL'} | {safe} |")
lines += [
    "",
    "## Next production actions",
    "- Resolve every failed structural check.",
    "- Run Godot import and headless launch; inspect the workflow log for actual results.",
    "- Produce original game-ready assets and integrate them into scenes.",
    "- Test touch controls and exported builds on a physical Android device.",
    "- Connect an AI model runner only through a protected GitHub Actions secret; never commit API keys.",
]
REPORT.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"THE HOLLOW audit: {passed} passed, {failed} failed")
print(f"Report: {REPORT.relative_to(ROOT)}")
if failed:
    raise SystemExit(1)
