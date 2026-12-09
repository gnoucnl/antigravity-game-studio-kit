---
name: studio-adopt-project
description: >-
  Analyzes and maps an existing, in-progress, or legacy game project when this kit is first
  dropped in. Fingerprints the engine and pinned version, traces entry scenes, core scripts,
  data configs, build/test commands, broken references, and technical debt without modifying
  source code. Use when onboarding onto an existing game to fix, refactor, or finish it.
---

# Studio Adopt Existing Game Project

Use this skill first whenever you drop `game-studio-kit` into an **already-existing game project** so every subsequent bug fix, feature, or polish pass is grounded in the real codebase—not assumptions.

## Step 1: Fingerprint Engine, Version & Toolchain (Read-Only)

Inspect the project root without modifying any game files:

1. **Engine & exact version:**
   - Unity: `ProjectSettings/ProjectVersion.txt`, `Packages/manifest.json` (render pipeline: Built-in/URP/HDRP, Input System, Cinemachine, Addressables, etc.).
   - Godot: `project.godot` (`config/features`, `run/main_scene`, `[autoload]`, `[input]`, renderer `forward_plus`/`mobile`/`gl_compatibility`, `addons/`).
   - Unreal: `*.uproject` (`EngineAssociation`, `Plugins`, `Modules`), `Config/DefaultEngine.ini`, `Source/`.
   - Web / Go: `package.json` / `go.mod`, build tool (`vite`, `webpack`, `esbuild`, `go build`), engine version (`three`, `phaser`, `pixi.js`, `ebiten/v2`).
2. **Git & repo health:** Check `git status`, recent commits (`git log -n 10 --oneline`), `.gitignore`, and LFS usage if applicable.

## Step 2: Trace Architecture & Runtime Flow

Map how the game actually runs from boot to gameplay:

1. **Entry point & scene flow:** Main scene / entry HTML / `GameMode` -> Title -> Gameplay -> Pause -> Win/Lose.
2. **Core gameplay scripts:** Player controller, camera, combat/interaction, AI/enemies, level/spawner, UI/HUD, audio manager, save/load manager.
3. **Data & asset layout:** Where configs live (ScriptableObjects, `.tres`, DataAssets, JSON), where 2D/3D/audio assets live, and whether hardcoded magic numbers dominate gameplay scripts.
4. **Build & test commands:** Identify any existing unit tests, headless runners, lint/typecheck commands, or export presets.

## Step 3: Health & Risk Scan (Find Issues Early)

Report only **verified** findings with exact file paths and line numbers:

- **Broken / missing references:** Missing script GUIDs, broken `preload()`/`res://` paths, missing asset imports, broken prefab/scene links, TypeScript/C#/C++ compile errors.
- **Lifecycle & physics hazards:** Frame-rate-dependent movement (missing `delta`/`Time.deltaTime`), physics calls in `Update`/`_process` instead of `FixedUpdate`/`_physics_process`, unsubscribed events/signals causing leaks.
- **Completeness gaps:** Missing pause menu, unreachable win/lose/retry loop, dead TODOs/FIXMEs, placeholder assets, missing audio feedback, unhandled resize/aspect ratios.
- **Tech debt hotspots:** Oversized god-classes (>500 lines), tight coupling between gameplay and UI, duplicate systems.

## Step 4: Output Concise `STUDIO_MAP.md` (Optional User-Approved Checkpoint)

Present a clear summary in chat covering:
1. **Project Profile** (Engine, exact version, render pipeline, target platform, build/test commands).
2. **Architecture Map** (Entry point, key folders, core systems with clickable file paths).
3. **Top Issues Found** (Ranked S1 Critical -> S4 Low with exact file/line references).
4. **Recommended Action Plan** (Stabilize/Fix -> Finish missing loop -> Polish -> Ship).

Offer to save this map to `STUDIO_MAP.md` at the project root so future sessions can orient instantly in one read. Do not modify any game code during adoption.
