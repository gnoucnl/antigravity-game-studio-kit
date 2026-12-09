# Game Design Document (GDD)

> **Title:** [Game Title]
> **Engine & Version:** [Unity / Godot / Unreal / Three.js / Phaser / Ebitengine + exact version]
> **Genre & Camera:** [e.g., 2D Action Platformer (Side-View) / 3D Action Roguelite (Top-Down)]
> **Target Platforms:** [Windows / Web / Android / macOS / Steam / itch.io]
> **Current Milestone:** [Prototype / Vertical Slice / Alpha / Beta / Release]

## 1. Elevator Pitch & Player Fantasy
- **Hook (1–2 sentences):** [What makes this game fun and distinct?]
- **References:** [2–3 reference games and what specifically is borrowed from each]
- **Target Mood & Pacing:** [e.g., snappy arcade action, tense tactical puzzle, cozy exploration]

## 2. Core 30-Second Gameplay Loop
1. **Player Action:** [What the player does moment-to-moment]
2. **Systemic Challenge:** [Obstacles, enemies, time/resource pressure]
3. **Feedback & Progression:** [Immediate juice/reward + medium-term upgrade or stage progression]

### Win, Loss & Retry Conditions
- **Win Condition:** [Concrete, measurable condition]
- **Loss Condition:** [Concrete, measurable condition]
- **Retry Flow:** [How fast the player gets back into action (< 2 seconds target)]

## 3. Controls & Input Actions
| Logical Action | Keyboard / Mouse | Gamepad | Touch (if applicable) |
| :--- | :--- | :--- | :--- |
| `Move` | WASD / Arrows | Left Stick / D-Pad | Virtual Stick |
| `Primary` | Left Click / Space / Z | South (A / Cross) | Tap / Action Button |
| `Secondary` | Right Click / Shift / X | East (B / Circle) | Secondary Button |
| `Interact / Special` | E / Q | West / North (X / Y) | Context Button |
| `Pause` | Esc / P | Start / Options | Pause Icon |

## 4. Systems & Data-Driven Tuning Knobs
List each gameplay system and its external config parameters (ScriptableObject / Godot Resource / UE DataAsset / JSON):
- **Player Controller:** speed, acceleration, jump/dash timings, coyote time, buffer window
- **Combat / Interaction:** damage formulas, cooldowns, invulnerability frames, knockback
- **Progression / Economy:** XP curve, drop rates, wave pacing, difficulty scaling
- **Save & Persistence:** what persists across sessions and save format/versioning

## 5. Visual & Audio Direction
- **Visual Style & Palette:** [Stylized PBR / Low-Poly / Pixel Art / 2D HD + key color roles]
- **Asset Pipeline:** [Blender GLB/FBX / 2D Sprite sheets / Godot Maneki VFX / Gemini AI concept]
- **Audio Plan:** [Core SFX list, adaptive/looping BGM mood, UI feedback sounds]

## 6. Scene Flow & HUD
- **Scene FSM:** `Boot` -> `Title` -> `Gameplay` -> `Pause / Overlay` -> `Victory / Game Over`
- **HUD Layout:** [Top-left / Top-right / Bottom elements, safe-area margin rules]

## 7. Vertical Slice Scope & Cuts
- **In Scope (Build Now):**
  - [ ] Core playable loop in 1 representative stage/arena
  - [ ] Complete Start -> Play -> Win/Lose -> Retry flow
  - [ ] Essential feedback (hit/impact VFX, core SFX, readable HUD)
- **Out of Scope (Defer Until Slice Is Fun):**
  - [ ] Extra biomes/characters, meta-shop, achievements, online multiplayer (unless core)

## 8. Performance Budgets & Acceptance Criteria
- **Target FPS / Frame Budget:** [e.g., 60 FPS / 16.67 ms on target hardware]
- **Verification Plan:** [Headless tests / automated smoke run / visual screenshot & playtest checklist]
