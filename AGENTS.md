# Game Studio Kit — Antigravity Workspace Guide

This project uses the **Antigravity Game Studio Drop-In Kit** to design, build, debug, polish, and ship games cleanly across **Unity**, **Godot**, **Unreal Engine**, **Web 2D/3D (Three.js, Phaser, PixiJS, Ebitengine WASM)**, and **Blender 3D**.

## 1. First Action in Any Session

1. Check if `STUDIO_MAP.md` or `GDD.md` already exists at the project root; read them first to orient quickly.
2. Activate **`game-studio-router`** (`.agents/skills/game-studio-router/SKILL.md`) to fingerprint the project's **exact engine and pinned version** and load **only the minimal skills** needed for the user's request (progressive disclosure—never bulk-load unrelated engines).
3. Respect the project's pinned engine version; never introduce newer APIs unless the user explicitly requests an upgrade.

## 2. Core Studio Workflows (Build -> Fix -> Finish)

Route tasks directly to the matching core skill in `.agents/skills/`:

| Goal | Primary Skill | When to Use |
| :--- | :--- | :--- |
| **Start / Design a Game** | `studio-game-design` | Turn an idea into a focused `GDD.md`, 30-second core loop, and vertical-slice plan. |
| **Adopt Existing Project** | `studio-adopt-project` | First session on an existing/messy game repo—maps scenes, scripts, bugs, and tech debt into `STUDIO_MAP.md`. |
| **Debug & Fix Bugs** | `studio-bug-hunt-fix` | Reproduce -> isolate root cause -> minimal safe fix -> regression check (no unrelated refactors). |
| **Create / Upgrade 3D Art** | `studio-3d-art-pipeline` | **Mandatory for 3D models** (houses, characters, trees, props): searches free libraries first, shows multiple candidates for user approval, offers external 3D generation handoff if none fit, and optimizes/rigs/adds colliders & effects only after approval. |
| **Polish, Juice & Optimize** | `studio-polish-juice` | Game feel, hit-stop, VFX/SFX coverage, UI safe margins, and measured performance hardening. |
| **QA, Build & Ship** | `studio-qa-release` | Smoke/edge-case QA checklist, exported build validation, and handoff to Steam / itch.io / Android. |

Additional engine, discipline, genre, workflow, and Blender packs live under `.agents/skill-packs/` (registered via `.agents/skills.json`) and load on demand.

## 3. Coordinate with Installed Plugins & MCP Servers

Always prefer live official tools when available in the user's Antigravity session:

* **Unity:** Always consult the installed **`using-unity`** plugin (33 official skills including `unity-cli`, `unity-pipeline`, `craft-game-floors`, URP, UI Toolkit, Input, Physics, Audio, Multiplayer/UGS) alongside `.agents/skill-packs/unity/`.
* **Godot:** Use **`godot` MCP** (`godot_catalog`, `godot_call`) for live scene/node operations alongside `.agents/skill-packs/godot/` (including **`maneki-vfx`** for procedural GLSL VFX).
* **Blender 3D:** Always start 3D art requests with **`studio-3d-art-pipeline`** (free-first multi-candidate comparison + user approval gate + external 3D tool handoff), then execute technical optimization/export with **`blender` MCP** (`search_assets`, `import_asset`, `execute_blender_code`, `look`) via `blender-mcp-game-assets` or headless scripts via `blender-image-to-3d`.
* **Gemini Media & World Gen:** Use the installed **`gemini-api`** plugin (`gemini-api-cli`, `genie-4-live-world`, `gemini-omni-flash-api`, `gemini-live-api-dev`) for concept art, sprites, audio/music prototypes, cutscenes, or interactive world experiments.
* **Android Mobile:** Use the installed **`android-cli-plugin`** for Android builds, device testing, and Play Games Level Up compliance.

## 4. Non-Negotiable Engineering Guardrails

Detailed rules live in `.agents/rules/gameplay-architecture.md` and `.agents/rules/verification-and-quality.md`:

* **Playable loop first:** Prioritize a working Start -> Play -> Win/Lose -> Retry vertical slice before scaling content.
* **Data-driven gameplay:** Store tuning values (speeds, damage, timers, wave tables) in engine data configs (`ScriptableObject`, `.tres`, `DataAsset`, JSON), not hardcoded magic numbers.
* **Frame-rate independent & decoupled:** Use `delta`/fixed timesteps cleanly; connect gameplay and UI through events/signals rather than tight direct references.
* **Minimal diffs on fixes:** Bug fixes touch only what resolves the root cause—no silent fallbacks and no unrequested sweeping refactors.
* **Honest verification:** Never claim a build, shader, or performance budget passed without running or observing it. Explicitly distinguish what was verified programmatically from what requires live human playtesting.
