---
name: studio-game-design
description: >-
  Guides interactive game design, 30-second core loop definition, scope control, and concise
  Game Design Document (GDD.md) authoring for any 2D or 3D engine (Unity, Godot, Unreal, Web).
  Use when starting a new game, designing a major gameplay system, or turning a rough idea into
  a concrete vertical-slice build plan.
---

# Studio Game Design & Scope Blueprint

Use this skill to move cleanly from a rough game idea to an actionable, playable vertical slice without over-engineering or scope creep. Works for both 2D and 3D games across Unity, Godot, Unreal, and Web engines.

## 1. Co-Creation Interview (One Decision Block at a Time)

Do not dump a 40-question form. Resolve decisions in dependency order, proposing a sensible default for every choice so the user can approve or adjust quickly:

1. **Core Hook, Genre & Perspective:**
   - 1-sentence player fantasy and primary inspiration.
   - Genre (platformer, top-down action/RPG, roguelike, FPS/TPS, puzzle, tactics, card, survival, cozy, etc.).
   - Camera & space (2D side-view, 2D top-down, isometric, 3D third-person, 3D first-person, fixed/ortho).
2. **Core 30-Second Loop & Win/Loss:**
   - Exact player loop: `Observe -> Decide/Act -> Challenge/Risk -> Feedback/Reward`.
   - Reachable **Win** and **Loss** conditions + fast retry/continue loop.
3. **Engine, Target Platform & Controls:**
   - Confirmed engine (or recommend based on scope: Godot/Web for fast 2D & indie 3D, Unity for cross-platform/mobile/URP, Unreal for high-fidelity 3D).
   - Target platform(s) and input devices (Keyboard+Mouse, Gamepad, Touch).
4. **Visual, Audio & Asset Strategy:**
   - Art direction & resolution/poly budget tier (greybox prototype first -> stylized/pixel/PBR).
   - Asset pipeline: Blender 3D (`blender-mcp-game-assets` / `blender-image-to-3d`), 2D sprites (`create-game-assets`), AI concept/audio prototypes (`gemini-api-cli`), Godot VFX (`maneki-vfx`).
5. **Vertical Slice Scope (Cut Ruthlessly):**
   - Define the smallest **playable end-to-end slice** (Boot -> Title -> 1 playable level/encounter -> Win/Lose -> Retry).
   - Explicitly list **Out of Scope for Milestone 1** to prevent feature creep.

## 2. Author `GDD.md`

Compile confirmed decisions into `GDD.md` at the project root using [references/gdd-template.md](./references/gdd-template.md). Keep every numeric gameplay value marked as a **data-driven tuning knob** (config file / ScriptableObject / Resource / DataAsset), never hardcoded.

## 3. Build Order (Playable First, Content Second)

Always structure execution in 4 milestone gates:

1. **Gate 1 — Greybox Core Mechanic:** Movement/input + core interaction + win/lose state works with simple shapes and zero fancy art. Verify feel first (`prototype-fast`).
2. **Gate 2 — Complete Game Loop:** Boot -> Title -> Play -> Pause -> Victory/Game Over -> Retry + basic HUD & save/settings if needed.
3. **Gate 3 — Art, Audio & Game Feel Pass:** Replace greybox with coherent assets, VFX, SFX/BGM, camera feel, and hit-stop (`studio-polish-juice`).
4. **Gate 4 — QA & Release:** Edge cases, performance profiling, target build export (`studio-qa-release`).

## Verification Before Coding

Before writing gameplay code for a new game, confirm:
- [ ] Core 30-second loop and win/lose conditions are concrete and testable.
- [ ] Engine, camera/perspective, and input actions are locked.
- [ ] Vertical slice scope and "Out of Scope" list are agreed with the user.
- [ ] Data-driven config format for the chosen engine is defined.
