---
name: web-playtest-verify
description: >-
  Runs and visually verifies browser-based 2D/3D games (Three.js, Phaser, PixiJS, HTML5 Canvas,
  or Go/Ebitengine WASM) by launching the local dev server, checking console/runtime errors,
  inspecting rendered frames, and testing gameplay input and win/lose/retry loops. Use whenever
  verifying changes or playtesting a web game.
---

# Web Game Playtest & Visual Verification

A clean build is never proof that a web game actually renders, responds to input, and plays properly. Use this skill to verify browser games visually and interactively.

## 1. Identify Build & Dev Command

Check `package.json` or `go.mod` in the game project root:
- **Vite / JS / TS games (Three.js, Phaser, PixiJS):** check `scripts.dev` (e.g., `npm run dev -- --port 5173 --strictPort`) and `scripts.build`.
- **Go / Ebitengine WASM games:** build `GOOS=js GOARCH=wasm go build ...` and serve the static folder locally.
- Always run typecheck/build (`npm run build` or `go test -race ./...`) first so syntax or bundle errors are caught immediately.

## 2. Launch & Visual Browser Inspection

1. Start the local dev server (note: on Windows, remember Antigravity's browser subagent or local browser access rules—if the user needs to view it in their browser, start the server so it is reachable).
2. Inspect the live game page in the browser (using the `browser` subagent when inspecting live visual UI/canvas state):
   - Check the **browser console** and **network tab** for 404 assets, WebGL context errors, uncaught exceptions, or CORS issues.
   - Verify the **Title / Boot screen** renders cleanly with readable HUD/UI inset from viewport edges (no clipped text or scrollbars).
   - Trigger **Start** (unlocking Web Audio on first user gesture) and test core movement/actions.
   - Verify **Pause**, **Win / Game Over**, and **Retry** reset game state cleanly with zero leaked timers, duplicate listeners, or stuck entities.
   - Resize the viewport (desktop 1280×720, narrow/mobile if supported) to confirm canvas scaling and aspect ratio handling.

## 3. Quality & Polish Checkpoints

While observing the running game, flag any of these defects immediately:
- Black/blank canvas, blurry pixel art (`imageSmoothingEnabled` / nearest-neighbor missing), or broken aspect stretching.
- Missing visual feedback on collisions/hits (no particles, flash, or subtle screen shake).
- Audio failing to play or throwing `AudioContext was not allowed to start` warnings.
- Uncapped `requestAnimationFrame` delta spikes after switching browser tabs (`dt` should be clamped, e.g., `Math.min(dt, 0.05)`).

## 4. Report Honestly

Always separate:
1. **Verified automatically / visually:** build status, console errors (0 or list), screens/states observed.
2. **Needs human playtest:** tactile control feel, difficulty curve, and audio mix balance.
