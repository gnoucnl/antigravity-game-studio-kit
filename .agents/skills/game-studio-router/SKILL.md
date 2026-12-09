---
name: game-studio-router
description: >-
  Master dispatcher for all game-development requests: auto-detects the project's game engine
  (Unity, Godot, Unreal, Three.js, Phaser, PixiJS, Ebitengine, Blender 3D, or custom) and routes
  to the minimal set of studio lifecycle, engine, discipline, and genre skills. Use at the start
  of any build, debug/fix, polish, or release task in a game project.
---

# Game Studio Master Router

Entry point for building, fixing, and finishing games inside Antigravity. Detect the engine first, classify the phase (**Build / Fix / Polish & Ship**), coordinate with any installed official plugins or MCP servers, and load ONLY the minimal set of skills required.

## Step 1: Detect Engine and Pinned Version

Scan the workspace root for the highest-confidence fingerprint (choose **one** primary game engine; Blender can pair alongside any 3D engine):

| Engine | Primary Fingerprint | Version Source | Skill Pack |
| :--- | :--- | :--- | :--- |
| **Unity** | `Assets/` + `ProjectSettings/ProjectVersion.txt` | `ProjectSettings/ProjectVersion.txt` | `.agents/skill-packs/unity/` + official `using-unity` plugin |
| **Godot** | `project.godot` | `config/features` in `project.godot` | `.agents/skill-packs/godot/` + `godot` MCP |
| **Unreal** | `*.uproject` | `EngineAssociation` in `*.uproject` | `.agents/skill-packs/unreal/` |
| **Three.js** | `package.json` with `three` | `package.json` / lockfile | `.agents/skill-packs/web/threejs-*` |
| **Phaser** | `package.json` with `phaser` | `package.json` / lockfile | `.agents/skill-packs/web/phaser-*` |
| **PixiJS** | `package.json` with `pixi.js` (game context) | `package.json` / lockfile | `.agents/skill-packs/web/pixijs-rendering/` |
| **Ebitengine** | `go.mod` with `github.com/hajimehoshi/ebiten/v2` | `go.mod` | `.agents/skill-packs/web/ebitengine-game/` |
| **Blender 3D** | `*.blend` files or 3D asset production task | Installed Blender / `blender` MCP | `.agents/skill-packs/blender/` |

For ambiguous projects, monorepos, or custom engines, read [references/engine-detection.md](./references/engine-detection.md) and [references/custom-engines.md](./references/custom-engines.md). Always respect the project's pinned engine version—never use APIs introduced after that version unless the user asks to upgrade.

## Step 2: Classify Intent into Studio Phase

Pick the matching studio lifecycle skill(s) in `.agents/skills/`:

| User Goal | Primary Studio Skill | Typical Follow-up Skills |
| :--- | :--- | :--- |
| **New game / feature design / GDD** | `studio-game-design` | `prototype-fast`, `game-docs`, genre skill, engine skill |
| **Opening an existing / messy game repo** | `studio-adopt-project` | engine skill, `studio-bug-hunt-fix` |
| **Fix bug / crash / physics / lag / broken UI** | `studio-bug-hunt-fix` | matching engine skill + `physics-tuning` or `performance-optimization` |
| **Make it feel good / visuals / audio / optimize** | `studio-polish-juice` | `game-feel`, `audio-design`, `game-ui-ux`, `performance-optimization`, `maneki-vfx` (Godot) |
| **Playtest / QA / build / export / ship** | `studio-qa-release` | `web-playtest-verify`, `unity-build-pipeline`, `godot-export`, `unreal-packaging`, `itch-publish`, `steam-publish` |
| **3D art: characters, houses, trees, props, vehicles** | `studio-3d-art-pipeline` | `blender-mcp-game-assets`, `blender-image-to-3d`, `maneki-vfx` (Godot), engine import/animation skill |

## Step 3: Coordinate with Installed Official Plugins & MCP Servers

Before editing scene files manually or writing boilerplate from memory, leverage tools already installed in the user's Antigravity session:

* **Unity Official Plugin (`using-unity`):** Always read `using-unity` first for Unity URP, UI Toolkit, Input/Physics, AudioMixer, Addressables, Localization, IAP, Multiplayer/UGS, `unity-cli`, `unity-pipeline`, and `craft-game-floors`. Pair with `.agents/skill-packs/unity/` for architectural patterns and version guardrails.
* **Godot MCP (`godot_catalog`, `godot_call`):** Use live Godot MCP tools when inspecting or modifying scenes/nodes in a running Godot session, paired with `.agents/skill-packs/godot/` skills (`godot-gdscript`, `godot-nodes-scenes`, `maneki-vfx`, etc.).
* **Blender MCP (`search_assets`, `import_asset`, `get_scene_info`, `execute_blender_code`, `look`, `generate_3d`):** Always route 3D art requests through **`studio-3d-art-pipeline`** first (search free libraries with previews -> multi-candidate user approval -> restyle or external 3D handoff -> optimize/rig/colliders/effects only after approval). Use `blender-mcp-game-assets` and `blender-image-to-3d` for Blender technical execution.
* **Gemini API Plugin (`gemini-api-cli`, `genie-4-live-world`, `gemini-omni-flash-api`, `gemini-live-api-dev`):** Use for generating concept art, textures/sprites, cutscenes, voice/TTS, music prototypes, or Genie 4 interactive world experiments.
* **Android CLI Plugin:** Use for Android mobile game builds, device testing, and Android Play Games Level Up guidelines.

## Step 4: Progressive Disclosure & Composition Order

1. **Load minimally:** Read ONLY the selected `SKILL.md` files (typically 1 engine skill + 1 lifecycle or discipline skill + at most 1 genre skill). Never bulk-load an entire pack.
2. **Compose in order:** `Engine fundamentals` -> `Discipline concept` -> `Genre structure` -> `Lifecycle / Workflow`.
3. **Announce briefly:** State in 1–2 lines which engine version was detected and which skills are being loaded before executing.
4. **Deep reference:** Consult [references/routing-table.md](./references/routing-table.md) only when mapping nuanced triggers or resolving overlap between two skills.
