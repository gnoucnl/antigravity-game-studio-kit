---
name: blender-mcp-game-assets
description: >-
  Production workflow for creating, inspecting, optimizing, and exporting game-ready 3D assets
  using the installed Blender MCP server (get_scene_info, execute_blender_code, generate_3d,
  search_assets, import_asset) for Unity, Godot, Unreal Engine, and Three.js. Use when building
  or fixing 3D props, characters, environments, colliders, UVs, materials, or GLB/FBX exports
  with Blender MCP. For strict reference-image silhouette-gated headless builds, pair with
  blender-image-to-3d.
---

# Blender MCP Game Asset Pipeline

Use this skill for technical Blender execution when preparing, optimizing, rigging, and exporting game-ready 3D assets with the **Blender MCP** server.

> **Mandatory Front-Door Check:** For any request to create, source, or replace creative 3D art (characters, houses, trees, props, vehicles), ALWAYS run **`studio-3d-art-pipeline`** first so the agent searches free libraries (`search_assets` with previews), presents multiple candidates for user approval (or hands off to external 3D generation), and NEVER optimizes or imports into the game before explicit user approval.

## 1. Inspect First, Then Choose Mode

1. Call `get_addon_status` and `get_scene_info` first to see available libraries, Blender version, collections, units, and objects before modifying anything.
2. **Choose the right workflow:**
   - **Free-first sourcing, restyling, or finishing an approved external `.glb`/`.fbx`:** Follow **`studio-3d-art-pipeline`** using `search_assets` (`previews=6`), `import_asset`, `execute_blender_code`, and `look` (`mode="angles"` / `mode="frames"`). Never call paid `generate_3d` without user approval.
   - **Strict concept-art / turnaround accuracy with automated headless scripts:** Pair with `blender-image-to-3d` (`validate.py`, `bake_maps.py`, `export_delivery.py`, `roundtrip.py`).

## 2. Canonical Game-Ready Standards (Enforce Before Export)

Run these checks via `execute_blender_code` before exporting any asset:

* **Real-World Scale & Origin:**
  - `1 Blender unit = 1 meter`. Apply transforms (`Ctrl+A` -> Scale & Rotation; Location only when intended) so scale is `(1, 1, 1)` on every exported mesh and armature.
  - Place pivot/origin cleanly: ground center `(0, 0, 0)` for characters/props/vehicles; grid corner for modular architecture kits; weapon grip for held items.
* **Clean Naming & Collections:**
  - Prefix by asset category (`CH_`, `PR_`, `EN_`, `WP_`, `VH_`) and eliminate `.001` suffixes.
  - Separate delivery meshes (`EXPORT` / `LOW`), collision proxies (`COL_` / `UCX_`), and attachment empties (`SOCKET_`) from cameras, lights, and high-poly sculpts.
* **Topology & Normals:**
  - Remove loose vertices, zero-area faces, duplicate vertices (`merge by distance`), and fix inverted normals (`recalculate_outside`).
  - Keep triangle counts within target budget (e.g., mobile/indie prop 300–3k tris, hero character 10k–40k tris, stylized modular piece 100–2k tris). Build LOD1/LOD2 for large or repeated scene assets.
* **UVs & PBR Materials:**
  - Ensure non-overlapping UVs with consistent texel density for baked/unique assets; pack PBR maps cleanly (BaseColor sRGB, Normal Non-Color, Roughness/Metallic Non-Color).
  - Never rely on Blender-only procedural shader nodes for export—bake them to image textures first if exporting to a game engine.

## 3. Target Engine Export Presets

| Target Engine | Preferred Format | Axis & Import Notes |
| :--- | :--- | :--- |
| **Godot 4** | `.glb` (glTF 2.0 Binary) | Native glTF support (+Y Up, `-Y` forward in Blender maps cleanly). Prefix colliders `-col` / `-colonly` if using Godot auto-import suffixes. |
| **Three.js / Web** | `.glb` (+ Draco / KTX2 optional) | Always `.glb`, embed compressed WebP/PNG textures, minimize node count & draw calls, target < 2–5 MB per hero asset. |
| **Unity** | `.fbx` or `.glb` (with glTFast) | For FBX: `Apply Unit = True`, `Bake Space Transform` (check armature rotation!), `Z Forward / Y Up` matching Unity; verify normal map green channel (OpenGL = Unity default). |
| **Unreal Engine 5** | `.fbx` or `.glb` | Unreal uses `1 unit = 1 cm` and DirectX normal green (`-Y`). Set FBX smoothing to `FACE` or `EDGE`; name convex colliders `UCX_<MeshName>_01`. |

## 4. Visual & Round-Trip Verification

1. Inspect the asset from multiple angles (`look` or clay/material preview render) checking silhouette readability at gameplay distance, scale against a 1.8m human proxy, and UV stretching.
2. Export ONLY the selected delivery objects (never default camera/lamp/helper empties).
3. Verify the exported file exists on disk, check file size and triangle/material count, and confirm clean import in the target engine (or via a blank Blender round-trip check).
