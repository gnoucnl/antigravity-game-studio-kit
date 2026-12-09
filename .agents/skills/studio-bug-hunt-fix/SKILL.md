---
name: studio-bug-hunt-fix
description: >-
  Systematic workflow to diagnose, isolate root causes, implement minimal safe fixes, and verify
  game bugs across Unity, Godot, Unreal, and Web engines. Use whenever fixing crashes, gameplay
  defects, physics glitches, input drops, UI breakage, save corruption, rendering/shader artifacts,
  memory leaks, or regressions in a game project.
---

# Studio Bug Hunt, Root-Cause Debug & Minimal Fix

Never patch symptoms blindly. Isolate the root cause, apply the **minimum safe diff**, and prove the fix works without breaking adjacent systems.

## Phase 1: Triage & Reproduction Spec

Clarify (or extract from logs/code) before editing:
1. **Severity:**
   - **S1 Critical:** Crash, freeze, softlock, save corruption, cannot progress/boot.
   - **S2 High:** Major gameplay mechanic broken or visibly wrong, game still runs.
   - **S3 Medium:** Degraded behavior with workaround, minor state glitch.
   - **S4 Low:** Cosmetic/visual polish issue, typo.
2. **Exact Repro Steps:** Scene/level, initial state, input sequence, expected vs actual behavior, and error log / stack trace (if available).

## Phase 2: Root-Cause Investigation (Game-Specific Checklist)

Inspect the exact execution path from input/event to state mutation to rendering. Check common game-dev root causes first:

* **Execution Order & Lifecycles:**
  - Null references from init order (`Awake`/`Start`/`OnEnable`, `_init`/`_ready`/`_enter_tree`, `BeginPlay`/constructor, async asset load race).
  - Accessing destroyed/freed nodes or GameObjects without validity checks (`is_instance_valid`, Unity null check, `IsValid`).
* **Timestep & Physics Bugs:**
  - Movement/cooldowns missing `delta` / `Time.deltaTime` (FPS-dependent behavior).
  - Moving physics bodies in render loop (`Update`/`_process`) instead of fixed step (`FixedUpdate`/`_physics_process`), or tunneling through thin colliders at high speed.
  - Collision layer/mask mismatch, trigger vs solid collider mismatch, scale on collider parent.
* **State Machine & Softlocks:**
  - Missing state exit cleanup (stuck invulnerability, stuck `time_scale = 0`, locked player input after cutscene/pause/death, un-reset static/autoload state on retry).
* **Events, Signals & Memory Leaks:**
  - Duplicate event subscriptions on scene reload, missing disconnect/unsubscribe on destroy, unpooled objects spawned every frame.
* **Input & UI:**
  - Consumed input events (`_input` vs `_unhandled_input`, EventSystem focus/blocking raycast, lost focus on Alt-Tab, wrong action map active after pause).
  - Anchor/canvas scaler misconfiguration clipping HUD at 16:9 / 21:9 / 4:3 or DPI scaling.
* **Rendering, Shaders & Assets:**
  - Wrong color space (sRGB vs Linear), flipped normal-map green channel (OpenGL vs DirectX), missing shader keyword/uniform, Z-fighting, sorting layer / render queue conflict.

Read the relevant engine skill (e.g., `godot-physics`, `unity-physics`, `unreal-cpp-gameplay`, `phaser-arcade-physics`) if an engine-specific API trap is suspected.

## Phase 3: Minimal Safe Fix Plan

Before editing code:
1. State the **exact root cause** (file + line + mechanism).
2. Propose the **minimal change** needed to eliminate the root cause.
3. **Strict hotfix boundary:** Do NOT mix unrelated refactors, formatting sweeps, or new features into a bug fix. If you spot secondary tech debt, log it separately instead of changing it silently.
4. **Zero silent fallbacks:** Never mask a missing asset, broken reference, or failed check with a silent `try/catch {}` that hides the underlying bug—handle or surface errors explicitly.

## Phase 4: Implement, Verify & Regression Check

1. Apply the focused fix.
2. **Verify directly:**
   - Run compiler/typecheck/headless tests (`dotnet build`, `godot --headless ...`, `npm run build` / `vitest` / `playwright`, `go test -race ./...`, `unity-pipeline`, etc.) if available in the environment.
   - Check every caller of modified functions/signals/events (`grep`/search) to verify no regression in adjacent systems.
   - For visual/UI/gameplay bugs that require live editor or manual play, state clearly what was verified programmatically vs what still needs live playtest confirmation.
3. **Report concisely:**
   - **Root Cause:** 1–2 sentences with file links.
   - **Fix Applied:** Exact files changed and why.
   - **Verification:** Commands run & exact observed results (plus any manual playtest step for the user).
   - **Regression Risk / Follow-ups:** Any adjacent edge cases or deferred cleanup.
