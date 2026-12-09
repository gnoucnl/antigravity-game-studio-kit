# Free 3D Asset Sources, External Generators & Rigging Handoff Guide

Reference catalog for `studio-3d-art-pipeline`. Always check licenses before commercial shipping and record any `CC-BY` credits in the project's attribution file.

---

## 1. Free 3D Asset & PBR Material Libraries

### A. Built-in Live Search (via Blender MCP `search_assets` / `import_asset`)
| Source | License | Best For | Search Tips |
| :--- | :--- | :--- | :--- |
| **Poly Haven** (`polyhaven`) | **100% CC0** | Realistic PBR textures (brick, roof tiles, weathered wood, mud, stone), HDRIs, high-quality realistic props | Use `asset_type="textures"` + `min_size_m=2` for walls/floors to restyle other models cleanly. |
| **Poly Pizza** (`polypizza`) | **CC0 / CC-BY** | Stylized & low-poly houses, trees, nature, animals, furniture, props | Pass `licence="CC0"` for attribution-free models, `animated=true` for pre-animated assets. |
| **Sketchfab** (`sketchfab`) | Mixed (**check CC0 / CC-BY**) | Regional architecture (Asian/Vietnamese houses, boats, bicycles), unique props, stylized characters | Always request `previews=6`, inspect face count and license before importing. |

### B. Top External 100% CC0 Packs (Manual Download -> Drop into `imports_raw/`)
| Library | URL | License | Best For |
| :--- | :--- | :--- | :--- |
| **Quaternius** | https://quaternius.com | **CC0** | Rigged stylized characters, **Universal Animation Library (UAL)**, modular buildings, trees, animals, crops. |
| **Kenney** | https://kenney.nl/assets | **CC0** | Ultra-clean modular stylized 3D kits (nature, town, furniture, vehicles, food, fantasy). |
| **KayKit** | https://kaylousberg.itch.io | **CC0** | Cohesive stylized chibi/indie characters, rigs, animations, and dungeon/village props. |
| **AmbientCG** | https://ambientcg.com | **CC0** | Huge PBR material library (plaster walls, mossy tiles, bamboo, rattan, wood planks, dirt roads). |
| **OpenGameArt** | https://opengameart.org | CC0 / CC-BY | Classic indie 3D props, trees, audio, and textures (filter by CC0). |

---

## 2. External 3D Generation Handoff (Free / Open-Source & Freemium Tools)

When no free library model matches the desired look, hand the user a **2-step Image -> 3D** plan:

### Step 1: Approved 2D Concept Image Rules
Give the user a prompt (or generate via Gemini Image for approval) following these strict rules for clean 3D reconstruction:
- **Single isolated object** centered in frame, plain solid white or light grey background, zero text/watermarks/ground shadows.
- **Even, soft diffuse lighting** (no harsh black shadows or glowing bloom that gets baked into Albedo).
- **Characters:** Full body standing in **A-Pose or T-Pose**, feet slightly apart, arms clear of torso, symmetrical clothing, front view (plus optional back/side turnaround).
- **Houses / Buildings:** Crisp 3/4 isometric or front-perspective architectural view showing roofline, walls, doors, windows, and foundation clearly.
- **Trees / Foliage:** Clear trunk + distinct stylized foliage clusters (avoid thin wispy hair-like leaves that AI meshers turn into noisy blobs).

### Step 2: Recommended External 3D Generators
| Tool | Cost / License | Strengths | Recommended Export |
| :--- | :--- | :--- | :--- |
| **Microsoft TRELLIS / TRELLIS.2** | **Free / MIT** (Hugging Face Spaces or local GPU 12–24GB / ComfyUI-3D) | Top open-source geometry + full PBR maps (Albedo, Normal, Roughness, Metallic); safe for commercial games. | `.glb` (PBR textures embedded) |
| **Tencent Hunyuan3D 2.x** | **Free / Open-weight** (Hugging Face Spaces or local GPU) | Very sharp silhouette & stylized details for characters, creatures, architecture, and props. | `.glb` |
| **Tripo / Meshy / Hyper3D Rodin** | Freemium web tiers (daily/monthly free credits) | Fastest web UI; supports quad remesh, PBR maps, and character T-pose / A-pose options. | `.glb` (quad/game-ready preset if available) |

### Step 3: External Handoff Template (Give This Exact Block to the User)
```text
📦 GÓI TẠO 3D NGOÀI — <Tên Asset>
1. Ảnh / Prompt 2D chuẩn: <dán prompt hoặc đường dẫn ảnh concept đã duyệt>
2. Công cụ gợi ý: TRELLIS.2 / Hunyuan3D (HF Space hoặc Local) — hoặc Meshy/Tripo bản miễn phí
3. Thiết lập xuất:
   - Định dạng: .glb (ưu tiên, nhúng sẵn texture) hoặc .fbx
   - Tư thế (nếu là nhân vật): A-Pose hoặc T-Pose
   - Tỉ lệ mục tiêu trong game: <chiều cao/rộng tính bằng mét, ví dụ cao 1.5m / nhà 8m x 6m>
4. Nơi lưu file trả lại cho Agent:
   <project_root>/imports_raw/<asset_name>.glb
5. Sau khi tải xong, nhắn: "Đã đặt file tại imports_raw/<asset_name>.glb — kiểm tra và hoàn thiện vào game."
```

---

## 3. Free Auto-Rigging & Animation Retargeting Pipelines

### A. Auto-Rigging a Static Character Mesh (Free)
1. **Reallusion AccuRIG** *(Free Windows desktop app)* — Best overall free auto-rigger for chibi & stylized humanoids (accurate fingers, wrists, knees, clean skin weights; exports FBX/GLB).
2. **Adobe Mixamo** *(Free web — royalty-free for compiled games)* — Fast auto-rig + thousands of motion-capture clips (`Idle`, `Walk`, `Run`, `Jump`, `Sit`, `Wave`, `Fishing/Casting`, `Pickup`).
3. **UniRig** *(Open-source GitHub)* — AI template-free auto-rigging for non-humanoids (dogs, birds, fish, creatures, stylized characters).

### B. Fast Animation Retargeting into Game Engines
* **Godot 4.4+:**
  - Use built-in **`SkeletonProfileHumanoid`** + **`BoneMap`** in the `.glb`/`.fbx` Import dock -> `Retarget` section.
  - Recommended free Godot 4 plugins for batch retargeting Mixamo & Quaternius UAL clips into reusable `.res` `AnimationLibrary` files:
    - **MixaBridge** (`uzairdeveloper223/mixabridge`)
    - **Godot Mixamo Animation Retargeter** (`RaidTheory/Godot-Mixamo-Animation-Retargeter`)
  - Keep **one shared `AnimationLibrary`** for custom game-specific actions (e.g., `Bike_ride`, `Boat_row`, `Fish_hold_overhead`, `Marbles_crouch`) mapped to `SkeletonProfileHumanoid` so every new character automatically inherits all game actions.
* **Unity:** Set Rig -> `Animation Type: Humanoid` -> Configure Avatar -> reuse any Humanoid Animator Controller & Mixamo/Quaternius clips.
* **Unreal Engine 5:** Use `IK Rig` + `IK Retargeter` from Mixamo/AccuRIG skeleton to Manny/Quinn or custom skeleton.

---

## 4. Engine-Specific Game-Ready Checklist (Quick Reference)

| Check | Godot 4 (GLB) | Unity (FBX / GLB) | Unreal 5 (FBX / GLB) | Three.js (GLB) |
| :--- | :--- | :--- | :--- | :--- |
| **Scale / Axis** | `1m`, `+Y Up`, `-Z Fwd` | `1m`, `+Y Up`, `+Z Fwd` | `1cm`, `+Z Up`, `+X Fwd` | `1m`, `+Y Up`, `+Z/-Z` |
| **Static Colliders** | Suffix `-colonly` (buildings/walls) / `-convcolonly` (props/trunks) | `COL_` proxy or Mesh/BoxCollider | `UCX_<Mesh>_01` convex hulls | Simplified collider mesh / BVH |
| **Normal Map Green** | OpenGL (`+Y`) | OpenGL (`+Y`) | DirectX (`-Y` flip green) | OpenGL (`+Y`) |
| **Foliage Wind** | Vertex Color (`R`/`A`: `0` root -> `1` tips) for `wind_sway.gdshader` | Vertex Color for URP Wind Shader | Vertex Color for World Position Offset | Vertex Color / custom shader |
| **Poly Budget (Indie)** | Prop `0.3k–2k` · Tree `1k–5k` · House `3k–15k` · Char `8k–25k` | Same | Higher allowed (Nanite optional), keep mobile/indie clean | Strict: `< 5k` props, `< 20k` hero, `< 3MB` GLB |
