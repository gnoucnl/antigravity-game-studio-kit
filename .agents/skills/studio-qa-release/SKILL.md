---
name: studio-qa-release
description: >-
  Pre-release QA, smoke testing, edge-case hardening, and build/packaging readiness checklist
  for shipping a finished game across Unity, Godot, Unreal, and Web targets. Use before cutting
  a demo, alpha/beta build, itch.io upload, Steam release, or mobile build.
---

# Studio QA & Release Readiness

Verifies that a game is genuinely shippable—not just "runs on the dev machine once." Pair with engine export/packaging skills (`unity-build-pipeline`, `unity-build-size`, `godot-export`, `godot-gdscript-headless-testing`, `unreal-packaging`, `web-playtest-verify`, `itch-publish`, `steam-publish`).

## Phase 1: Automated Build & Smoke Gate

Run whatever automated checks the project supports (and report clearly if a check could not run):
1. **Clean build / typecheck:** Compile all scripts with zero errors and review critical warnings.
2. **Automated unit / headless tests:** Run the full test suite (`go test -race ./...`, `vitest`/`playwright`, Godot headless test runner, Unity EditMode/PlayMode tests, UE automation tests). Never disable failing tests to pass.
3. **Exported build test:** Test the **actual packaged/exported build** (not only Editor Play Mode), because missing resource paths, stripped C# reflection types, case-sensitive file paths, and shader variant stripping only appear in exported builds.

## Phase 2: Functional & Edge-Case QA Checklist

Walk through every critical player flow and record `PASS`, `FAIL`, or `NOT TESTED`:

- **Complete Game Loop:**
  - [ ] Cold boot -> Title/Menu -> New Game -> Play -> Win -> Credits/Next -> Return to Menu.
  - [ ] Reachable Loss condition -> Game Over -> Retry resets **all** state cleanly (HP, score, timers, spawned enemies, audio, `time_scale`, input locks).
  - [ ] Pause -> Resume, Pause -> Settings, Pause -> Restart, Pause -> Quit to Title work cleanly from any gameplay state.
- **Input & Window Focus:**
  - [ ] Keyboard + Mouse work; Gamepad (if supported) works including menus with full focus navigation.
  - [ ] Alt-Tab / window blur / browser tab switch pauses cleanly or prevents stuck movement keys & runaway `delta` spikes on refocus.
  - [ ] Rapid button mashing (double-clicking Start/Retry, spamming pause during transitions) cannot duplicate scenes or softlock.
- **Display & Audio:**
  - [ ] Resizing window, fullscreen/windowed toggle, and common aspect ratios (16:9, 16:10, 4:3, ultrawide/mobile portrait) keep all UI readable inside safe margins.
  - [ ] Audio settings persist across restarts; no silent boot bug (Web Audio unlocked on first user gesture for browser builds).
- **Save / Load Integrity (if applicable):**
  - [ ] Save -> Quit -> Relaunch -> Continue restores exact expected state.
  - [ ] Missing or corrupted save file fails gracefully with fallback instead of crashing on boot.

## Phase 3: Packaging, Hygiene & Storefront Prep

- [ ] Debug cheats, dev overlays, verbose console spam, and test scenes are disabled or excluded from release builds.
- [ ] Build size checked for bloat (uncompressed WAVs where OGG/Vorbis fits, oversized 4K textures on tiny props, unused assets in build).
- [ ] `THIRD_PARTY_LICENSES` / asset credits and app icons / window title / version string (`vX.Y.Z`) are set properly.
- [ ] Platform-specific handoff:
  - **itch.io:** load `itch-publish` (butler push, `.itch.toml`, WebGL ZIP root `index.html`).
  - **Steam:** load `steam-publish` (SteamPipe depots, launch options, store checklist).
  - **Android:** use installed `android-cli-plugin` and Android Level Up checks.

## Phase 4: Release Verdict

Close with an explicit, honest verdict:
- **READY TO SHIP:** Clean release build verified, zero open S1/S2 defects, core QA checks passed.
- **NEEDS FIXES:** List every blocking S1/S2 item with exact file/repro before shipping.
- **PARTIALLY VERIFIED (MANUAL PLAYTEST REQUIRED):** List exact checks verified automatically vs checks the human must verify in the exported build (feel, audio, target hardware FPS).
