---
trigger: always_on
description: Core gameplay engineering standards across Unity, Godot, Unreal, and Web engines.
---

# Gameplay Architecture Standards

Apply these standards whenever writing or modifying gameplay, UI, physics, or engine code:

1. **Data-Driven Tuning Knobs:**
   - Keep balance and feel parameters (movement speed, jump height, damage, cooldowns, spawn waves, economy curves) in external engine data assets (`ScriptableObject` in Unity, `Resource`/`.tres` in Godot, `DataAsset`/`DataTable` in Unreal, JSON/config in Web/Go)—never scatter magic numbers across gameplay scripts.
2. **Frame-Rate Independence & Timestep Discipline:**
   - Multiply continuous motion and timers by delta time (`Time.deltaTime`, `delta`, `DeltaTime`, clamped `dt` on web).
   - Run physics body movement, forces, and collision queries inside fixed physics ticks (`FixedUpdate`, `_physics_process`, fixed-step accumulator)—never inside variable render/draw callbacks.
   - Clamp `dt` (e.g., `<= 0.05s`) in browser/custom loops so window focus loss or lag spikes cannot tunnel entities through walls.
3. **Decoupled Systems (Events Over Spaghetti):**
   - Gameplay logic must not directly manipulate HUD/UI widgets; emit events, signals, or delegates (Godot signals, C# events/UnityEvents, Unreal delegates, typed event buses) so UI observes state cleanly.
   - Unsubscribe/disconnect listeners on destroy/exit to prevent duplicate callbacks and memory leaks on scene reload.
   - Prefer dependency injection or clear scene/service boundaries over hidden mutable static singletons that leak state across retries.
4. **Clean State Transitions & Reset Integrity:**
   - Every gameplay state machine must clean up on exit (timers, hit-stop `time_scale`, input locks, active VFX/SFX loops).
   - Retry / New Game must cleanly reset all transient state (health, score, wave counters, pooled objects, pause flags).
5. **Respect Pinned Engine Versions & Project Conventions:**
   - Match the project's existing naming style, folder layout, and pinned engine version. Never introduce deprecated or future-version APIs.
