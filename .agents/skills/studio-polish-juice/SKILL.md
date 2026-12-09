---
name: studio-polish-juice
description: >-
  Runs a structured game polish, game-feel (juice), visual/audio upgrade, and performance
  hardening pass to turn a working prototype into a finished, responsive game. Use when a game
  feels flat, silent, clunky, visually rough, or suffers from FPS drops, stutter, or memory
  bloat before release.
---

# Studio Polish, Game Feel & Performance Pass

Transforms a working prototype ("it runs") into a finished, satisfying game ("it feels great and runs smoothly"). Pair with `game-feel`, `audio-design`, `game-ui-ux`, `performance-optimization`, and your engine's official tools (`using-unity` -> `craft-game-floors`, `maneki-vfx` for Godot, etc.).

## Phase 1: Baseline Audit (Never Fabricate Metrics)

Before touching code or assets, inspect the current build and record what is actually present vs missing:
- **Loop & Playability:** Does Start -> Play -> Win/Lose -> Retry work smoothly? Is there dead air or confusion?
- **Visual & Feedback Audit:** Which player actions lack immediate visual response (anticipation, impact, follow-through)?
- **Audio Coverage Audit:** List every player action, hit, pickup, UI click, and environment state that currently plays no sound or repeats an identical clip without pitch/volume variation.
- **Performance Hotspots (Static + Measured):**
  - Scan hot loops (`Update`, `_process`, `_physics_process`, `Tick`, `requestAnimationFrame`) for per-frame allocations, `Find`/`GetComponent`/`get_node` lookups, nested entity scans, unpooled spawns, and redundant raycasts.
  - **Honesty Rule:** If no runtime profiler data or committed FPS/memory budget exists, mark budget checks as **`NOT ASSESSED (no runtime profiler data)`**—never invent fake millisecond or FPS numbers.

## Phase 2: Game Feel & Visual Juice Pass

Apply high-leverage improvements prioritized by player impact (keep values in external config/tuning resources):

1. **Kinesthetics & Responsiveness:**
   - Tight input response (input buffering, coyote time for platformers, clear cancel windows, immediate visual acknowledgment on press).
   - Smooth camera framing (damped follow, look-ahead, subtle trauma-based screen shake scaled by accessibility setting).
2. **Impact & Action Clarity:**
   - Brief hit-stop / impact freeze (30–80 ms on heavy hits, never freezing audio or breaking time-scale cleanup).
   - Tiered particles: subtle bursts on footsteps/wall hits; bold bursts + flash/knockback on enemy defeat or heavy impacts (pool or cap particle counts).
   - Ambient motion: environmental particles (dust motes, stars, rain, wind sway) so scenes feel alive even when standing still.
3. **UI/UX Readability & Safe Areas:**
   - Keep HUD elements inset with safe-area margins—never flush against screen edges.
   - Crisp visual hierarchy: hover/focus/press states on every button, readable contrast, clear objective/health/feedback indicators, smooth screen transitions.

## Phase 3: Audio Polish Pass

1. **Complete SFX Coverage:** Every meaningful action (move/footstep, attack/shoot, hit confirm, damage taken, pickup, UI hover/confirm/back, win/lose stinger) has distinct audio feedback.
2. **Anti-Fatigue Variation:** Randomize pitch slightly (e.g., ±5–10%) and volume (e.g., ±1–2 dB) on repeated SFX; limit simultaneous voices for rapid-fire sounds.
3. **Mix & Bus Hierarchy:** Separate `Master`, `Music`, `SFX`, `UI`, and `Voice` buses with user-accessible volume sliders; duck music slightly on major stingers or dialogue.

## Phase 4: Performance Hardening (Measure -> Fix -> Re-Measure)

Fix ranked bottlenecks in order of real impact:
1. **Eliminate per-frame GC / allocations:** Cache references on init, reuse buffers/collections, pool bullets/enemies/particles/VFX.
2. **Reduce draw calls & overdraw:** Batch/atlas 2D sprites, merge static 3D meshes or use GPU instancing, add LODs for 3D assets, avoid huge stacked transparent quads.
3. **Async & warm-up:** Pre-compile shaders / warm up VFX pools on loading screen to eliminate first-use hitches; load heavy assets asynchronously.
4. **Degrade gracefully:** Provide graphics quality / particle density / screen-shake & flash accessibility toggles.

## Phase 5: Polish Verification Report

Before finishing, check and report explicitly:
- [ ] Every modified polish/juice value is exposed in data/config (not magic numbers).
- [ ] No regressions in core gameplay, pause/resume, or retry reset.
- [ ] Accessibility options exist (or are flagged) for screen shake, screen flashes, and audio volumes.
- [ ] Clear summary of **What was changed**, **What was verified**, and **What requires live human playtest** (feel, mix balance, pacing).
