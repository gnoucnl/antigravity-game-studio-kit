---
trigger: always_on
description: Verification honesty, minimal bug-fix scope, and performance safety rules for game development.
---

# Verification, Bug-Fix & Quality Discipline

1. **Minimal Safe Diffs for Bug Fixes:**
   - When fixing a bug, isolate the root cause first and change only the minimal code/assets required.
   - Do not bundle unrelated refactors, reformatting, or speculative feature changes into a bug fix.
2. **Zero Silent Fallbacks:**
   - Never hide missing assets, broken scene paths, null components, or failed shader/audio loads inside empty `try/catch` blocks or silent placeholder substitutions. Fail clearly or log actionable context.
3. **Honest Reporting — Never Fabricate Metrics or Test Passes:**
   - A syntax check or clean compile is **not** proof that gameplay, physics, UI, or shaders work.
   - If runtime profiling, headless tests, or visual verification could not be executed, mark them explicitly as **`NOT ASSESSED`** and state what the user needs to check in-engine.
   - Never invent FPS, frame-time, or memory numbers without actual profiler output.
4. **Hot-Path Performance Hygiene:**
   - Avoid per-frame memory allocations, repeated string concatenation, `FindObjectOfType`/`GetComponent`/`get_node` lookups, or unbounded `Instantiate`/`Destroy` churn inside `Update`/`_process`/`Tick`. Cache on init and pool high-frequency projectiles, enemies, and particles.
5. **Safe Asset & Scene Edits:**
   - When a live editor tool/MCP (`unity-cli`, `unity-pipeline`, `godot` MCP, `blender` MCP) is available, prefer it over risky hand-edits of complex serialized scene/prefab files.
   - Never delete user assets, scenes, or branches without explicit confirmation.
