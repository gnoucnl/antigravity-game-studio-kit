---
name: studio-3d-art-pipeline
description: >-
  End-to-end gated workflow for sourcing, comparing, approving, restyling, externally generating,
  rigging/animating, optimizing, and integrating creative, game-ready 3D art (characters, houses,
  trees, props, vehicles, environments) into Unity, Godot, Unreal, or Three.js. ALWAYS searches
  free 3D sources first, presents multiple visual candidates for user approval, provides an
  external 3D generation handoff when no free model fits, and NEVER optimizes or imports into
  the game before explicit user approval. Use whenever creating, upgrading, or replacing any
  3D model, character, building, foliage, or prop in a game.
---

# Studio 3D Art Pipeline (Free-First -> Multi-Option Approval -> External Handoff -> Game-Ready)

Never build creative 3D art from raw geometric Python (`bpy`) primitives unless the user explicitly asks for a greybox blockout. Follow this strict 5-phase gated pipeline so every 3D asset is **artistically approved by the user BEFORE optimization and game integration**, and arrives in-engine with clean materials, physics colliders, effects, and animations.

> **HARD GATES (NEVER SKIP):**
> 1. **Search free libraries first** and present **multiple candidates (3–6 options)** side-by-side with previews/metadata so the user can compare.
> 2. **NEVER optimize, decimate, rig, or export into the game project until the user explicitly approves** the chosen/restyled/generated model visually.
> 3. **If no free candidate satisfies the user**, provide a concrete **External 3D Tool Handoff Package** (approved 2D concept/prompt + recommended free external 3D tool + exact drop-off format/path) so the user can generate externally and hand the `.glb`/`.fbx` back to the agent to finish.

---

## Phase 1: Brief & Multi-Source Free Search (Report & Compare First)

1. **Lock Asset Requirements (concise, infer defaults from project style):**
   - Asset category: `Character` | `House / Interior` | `Tree / Foliage` | `Prop / Vehicle` | `Environment`.
   - Visual style matching the project (e.g., stylized PBR, toon/chibi, low-poly, realistic) + target real-world height/footprint in meters + whether it needs walkable interiors, animations, wind sway, or interact sockets.
2. **Search Multiple Free Libraries Before Creating Anything:**
   - If the **Blender MCP** server is available, call `get_addon_status` first, then run `search_assets` across **at least 2–3 free sources** with `previews=6` (when supported):
     - `source="polypizza"` (CC0 / CC-BY stylized low-poly; set `animated=true` when searching animated characters/animals).
     - `source="sketchfab"` (broad catalog including regional architecture, vehicles, stylized characters; always note license & triangle count).
     - `source="polyhaven"` (100% CC0 realistic props, foliage, and high-quality PBR materials/textures for restyling).
   - Also check local project folders (`file-glb/`, `assets/models/`, `blender_src/`) and curated 100% CC0 packs listed in [references/free-sources-and-external-handoff.md](./references/free-sources-and-external-handoff.md) (**Quaternius**, **Kenney**, **KayKit**, **AmbientCG**).
3. **Present a Multi-Candidate Comparison Report & STOP for User Approval:**
   Show a clean comparison table with **3–6 distinct candidates** (attaching thumbnails/previews whenever available):

   | # | Model / Name | Source | License | Poly / Rig / Anim | Style Match & Notes |
   | :-: | :--- | :--- | :--- | :--- | :--- |
   | 1 | ... | Poly Pizza / Sketchfab / Poly Haven / Quaternius | CC0 / CC-BY | ~X tris, static/rigged | Pros / cons & what would need tweaking |

   Then ask the user to choose via `ask_question` (or numbered options):
   - **`[A] Chọn mẫu #X để dùng trực tiếp`** -> Import into Blender, show multi-angle preview, wait for final approval before optimization.
   - **`[B] Chọn mẫu #X làm nền rồi sửa phong cách / ghép chi tiết (Kitbash + Retexture)`** -> Proceed to Phase 2A.
   - **`[C] Chưa ưng mẫu nào — Xuất gói hướng dẫn sinh 3D bằng công cụ ngoài (hoặc sinh AI 2 bước)`** -> Proceed to Phase 2B.
   - **`[D] Tìm thêm từ khóa / phong cách khác`** -> Refine query and re-run Phase 1.

---

## Phase 2A: Restyle / Kitbash Selected Free Model (In Blender)

Only run after the user selects a base candidate in Phase 1:
1. Import the chosen model via `import_asset(source=..., id=..., target_size=...)` (or from local disk) into a clean Blender staging scene.
2. Adapt to the game's art direction:
   - **Kitbash / Detail upgrades:** Combine parts from multiple free assets (e.g., swap roof tiles, add porch columns/windows/props, adjust silhouette proportions).
   - **Material & Style Unification:** Replace mismatched textures with cohesive CC0 PBR materials (`import_asset(source="polyhaven", asset_type="textures", ...)` or AmbientCG) or match the project's toon/stylized shader palette so assets from different authors look like one unified world.
3. **APPROVAL GATE #1 (Visual Look Review):**
   - Capture multi-angle renders using `look(mode="angles", views=["front","right","back","three_quarter"], shading="rendered")` (plus close-up / interior shot if walkable).
   - Present the renders to the user and **STOP**. Ask whether to:
     - **Approve & move to Phase 4 (Optimize + Rig + Colliders + Export to Game)**,
     - **Request further visual adjustments**, or
     - **Switch to Phase 2B (External 3D Generation Handoff)**.

---

## Phase 2B: External 3D Generation Handoff (When No Free Model Fits)

When no free model satisfies the user (or when the user prefers free/local external 3D generators):

1. **Step 1 — Lock 2D Visual Direction First (Never Text -> 3D Blindly):**
   - Draft a crisp **Image Generation Prompt** (clean neutral/white background, unlit even lighting, single isolated subject, full body in **T-Pose or A-Pose** for characters, clear front 3/4 view for buildings/props, matching the project's art style).
   - Optionally generate the 2D concept image with the installed **Gemini API** (`gemini-api-cli`) or Blender MCP `generate_image` (if requested by the user) and let the user approve the 2D look first, OR give the user the exact prompt to run in their preferred image tool.
   - *(Optional hybrid trick)*: If a free model from Phase 1 had good proportions/layout, export a quick greybox silhouette screenshot from Blender so the user can use it as an Image-to-Image / ControlNet composition guide!
2. **Step 2 — Provide the Concrete External 3D Tool Handoff Package:**
   Give the user a short, actionable card tailored to the asset type from [references/free-sources-and-external-handoff.md](./references/free-sources-and-external-handoff.md):
   - **Best Free / Open-Source Image-to-3D Tools:**
     - **Microsoft TRELLIS / TRELLIS.2** (MIT license — Hugging Face Space / local ComfyUI/GPU — crisp geometry + full PBR maps).
     - **Tencent Hunyuan3D 2.x** (Hugging Face Space / local — sharp stylized details & textures).
     - **Tripo / Meshy / Hyper3D Rodin** (free web tiers; or in-Blender `generate_3d` ONLY if the user explicitly approves spending credits).
   - **External Auto-Rigging (Optional for Characters):** **Reallusion AccuRIG** (free desktop app), **Adobe Mixamo** (free web), or **UniRig** (open-source GitHub).
   - **Exact Return Specs & Drop-off Folder:**
     - Format: **`.glb`** (preferred, textures embedded) or **`.fbx`** (with textures folder).
     - Pose (characters): **T-Pose or A-Pose**, symmetrical, limbs separated from torso.
     - Drop file into: `<project_root>/imports_raw/<asset_name>.glb` (or paste the absolute file path in chat) and tell the agent **"tiếp tục tối ưu và đưa mẫu này vào game"**.
3. **STOP and wait** for the user to supply the generated 3D file.

---

## Phase 3: Intake & Visual Approval of User-Supplied / External Model

When the user hands back a model generated externally (`.glb` / `.fbx` / `.obj` / `.blend`):
1. Load it into a clean staging scene in Blender (`execute_blender_code`), normalize temporary scale/ground placement, and run a non-destructive diagnostic:
   - Triangle count, loose/non-manifold geometry, UV presence, texture resolution, material count, armature/bone names (if rigged), and bounding box dimensions.
2. Render 4 views with `look(mode="angles", shading="rendered")` and present:
   - The visual preview + diagnostic report.
   - The exact proposed plan for **retopo/decimation budget, material restyle, rigging/animations, physics colliders, and engine effects**.
3. **APPROVAL GATE #2:** Wait for user confirmation before running optimization and writing files into the game project!

---

## Phase 4: Game-Ready Finishing (Optimize, Rig/Animate, Colliders & Effects)

Execute ONLY after user approval:

1. **Geometry & Transform Hygiene:**
   - Canonical scale: `1 unit = 1 meter`, facing convention matching target engine (`-Z` forward / `+Y` up for Godot glTF, `+Z` forward for Unity, `+X` forward for Unreal).
   - Origin at ground contact center (or grid corner for modular architecture); Apply Scale `(1,1,1)` & Rotation.
   - Remove doubles, loose vertices, zero-area faces, `.001` suffixes; recalculate outside normals.
   - Fit poly budget (Props: `300–2k` tris · Trees/Foliage: `1k–5k` · Houses/Landmarks: `3k–15k` · Characters: `8k–25k`) using clean Decimate/Retopo + bake high-to-low PBR maps (`Albedo`, `Normal`, `Roughness`, `Metallic`) if raw AI mesh exceeds budget. Generate `LOD1` / `LOD2` for large/repeated assets.
2. **Material & Texture Alignment:**
   - Consolidate into 1–2 clean materials (no missing/null material slots, no Blender-only unbaked procedural nodes).
   - Resize/compress textures appropriately (`512px–1024px` props/stylized, `2048px` hero/buildings) and match engine color space & normal green convention (OpenGL `+Y` for Godot/Unity/Three.js; DirectX `-Y` for Unreal).
3. **Rigging & Animations (Characters / Creatures / Animated Props):**
   - Standardize skeleton to Humanoid (`SkeletonProfileHumanoid` + `BoneMap` in Godot 4; Humanoid Avatar in Unity; IK Rig in Unreal).
   - Retarget reusable locomotion/action clips (**Quaternius Universal Animation Library CC0**, **Mixamo**, or the project's existing animation library such as the 13 clips in `CharacterRigAdapter`).
   - Author or polish any game-specific custom animations in Blender, then verify with `look(mode="frames", frame_count=8)` to confirm zero mesh tearing, joint collapse, or root drift.
4. **Physics Colliders, Interaction Sockets & Effects:**
   - **Godot 4:** Build simplified collider meshes with native import suffixes:
     - `-colonly` for walkable buildings/walls/stairs/ramps (leaving doorways cleanly open!).
     - `-convcolonly` for tree trunks, rocks, furniture, and convex props.
   - **Unity / Unreal:** Add clean collider proxies (`COL_` / `UCX_`) or configure primitive/convex colliders on import.
   - **Interaction Sockets:** Add named Empty nodes (`SOCKET_door`, `SOCKET_lamp`, `SOCKET_sit`, `SOCKET_hand_R`) so gameplay scripts attach interactions cleanly without hardcoded offsets.
   - **Dynamic Shaders & VFX:**
     - Trees/bushes/crops: paint **Vertex Colors** (weight `0` at trunk/root -> `1` at canopy tips) so wind shaders (e.g., `wind_sway.gdshader`) sway leaves naturally while keeping trunks planted.
     - Pair with `maneki-vfx` (Godot) / particle/light prefabs for lanterns, chimneys, water ripples, or impacts.

---

## Phase 5: Engine Import & In-Game Verification

1. Export clean `.glb` (Godot / Three.js / Unity glTFast) or `.fbx` (Unity / Unreal) into the project's assets directory (never overwriting raw sources in `blender_src/` or `imports_raw/`).
2. Wire into the game scene/script (preferring live `godot` MCP / `unity-cli` / `unity-pipeline` when available) and verify:
   - Zero import errors, zero `Parameter "material" is null` warnings, textures loaded properly.
   - Player walks smoothly around/through doorways without snagging or clipping colliders.
   - Animations trigger by exact clip name, wind/VFX shaders animate cleanly, and existing project headless tests still pass.
3. Record third-party attributions (for any CC-BY assets) in the project's credits/licenses file and report verified results + any manual visual check needed in-editor.
