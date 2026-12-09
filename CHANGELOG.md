# Changelog

## v1.1 (2026-12-09)

### Added
- **`PROMPT_PLAYBOOK.md`:** Comprehensive bilingual (Vietnamese & English) prompt cheatsheet covering 11 game-dev phases (project adoption, GDD & greybox prototyping, adding features, root-cause bug fixing, physics/UI/save/co-op debugging, safe refactoring, gated 3D art search & external tool handoff, polish/VFX/audio, performance profiling, automated testing/QA/release, multi-agent delegation, and engine-specific shortcuts).
- **`prompt-board.html`:** Standalone offline interactive bilingual Prompt Board (VI + EN / VI / EN toggle, live project context auto-fill with `localStorage` persistence, keyword search, 8 category filters, 1-click Copy buttons, and automatic Light/Dark/System theme support).
- **Installer Update (`install-to-game.ps1`):** Automatically copies `PROMPT_PLAYBOOK.md` and `prompt-board.html` into `.agents/prompts/` inside every target game project.

## v1.0 (2026-12-09)

First stable release of **Antigravity Game Studio Drop-In Kit**.

### Highlights
- **7 Core Studio Lifecycle Skills (`.agents/skills/`):**
  - `game-studio-router` — Auto-detects engine & pinned version and coordinates with installed plugins/MCPs.
  - `studio-game-design` — Interactive Socratic GDD & vertical-slice scoping.
  - `studio-3d-art-pipeline` — Free-first 3D art search with multi-candidate comparison, mandatory visual approval gates, external 3D generation handoff (TRELLIS.2 / Hunyuan3D / AccuRIG / Mixamo / UniRig), rigging/animation, physics colliders, and engine effects.
  - `studio-adopt-project` — Safe onboarding & health scan for existing/in-progress game projects.
  - `studio-bug-hunt-fix` — Root-cause debugging, minimal safe diffs, and regression checks.
  - `studio-polish-juice` — Game feel, VFX/SFX polish, UI safe margins, and measured performance hardening.
  - `studio-qa-release` — Pre-shipping QA, edge-case checks, and platform publishing handoff.
- **71 Modular Skill Packs (`.agents/skill-packs/` + `.agents/skills.json`):**
  - `disciplines` (15), `genres` (9), `workflows` (5), `unity` (9), `godot` (17, including `maneki-vfx`), `unreal` (6), `web` (8: Three.js, Phaser, PixiJS, Ebitengine WASM, `web-playtest-verify`), and `blender` (2: `blender-image-to-3d`, `blender-mcp-game-assets`).
- **2 Always-On Engineering Rules (`.agents/rules/`):**
  - `gameplay-architecture.md` & `verification-and-quality.md`.
- **1-Click Windows Installer (`install-to-game.ps1` & `install-to-game.bat`):**
  - Supports drag-and-drop, subfolder engine auto-detection (e.g., `game/project.godot`), automatic backup of existing non-kit `AGENTS.md`, and tailored `.agents/skills.json` generation.
