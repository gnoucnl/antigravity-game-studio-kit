# Antigravity Game Studio Drop-In Kit

Bộ công cụ **drop-in tinh gọn chuẩn Google Antigravity** gom sẵn các skill, rule và quy trình tốt nhất để **làm game, sửa chữa và hoàn thiện game** trên:

- **Unity** (bổ trợ mượt với plugin chính thức `using-unity` 33 skills)
- **Godot 4** (kèm **Maneki VFX** procedural GLSL VFX + phối hợp `godot` MCP)
- **Unreal Engine 5** (C++, Blueprints, Enhanced Input, Behavior Trees, Niagara, Packaging)
- **Web Game 2D/3D** (Three.js, Phaser, PixiJS, Go/Ebitengine WASM + kiểm thử trình duyệt)
- **Blender 3D Pipeline** (workflow `blender` MCP + pipeline dựng 3D từ ảnh tham khảo có validate/bake/export)

---

## Cách đưa vào dự án game (3 cách)

### Cách 1 — Kéo thả 1 giây (khuyên dùng trên Windows)
Kéo thư mục dự án game của bạn **thả thẳng vào file `install-to-game.bat`** (hoặc nhấp đúp `install-to-game.bat` rồi dán đường dẫn thư mục game).

Script sẽ:
1. **Tự nhận diện engine** của dự án (`project.godot` -> Godot, `Assets/ + ProjectSettings/` -> Unity, `*.uproject` -> Unreal, `package.json`/`go.mod` -> Web; thư mục trống -> cài đủ mọi engine).
2. Tự sao lưu `AGENTS.md` cũ (nếu có) thành `AGENTS.md.backup.<timestamp>`.
3. Chép `AGENTS.md`, `.agents/rules/`, 6 skill lõi và **đúng các gói skill cần thiết** kèm `.agents/skills.json` gọn nhẹ.

### Cách 2 — Lệnh PowerShell (tùy chọn engine)
```powershell
# Tự nhận diện engine
powershell -ExecutionPolicy Bypass -File .\install-to-game.ps1 -Target "D:\Games\MyGame"

# Cài sẵn tất cả mọi engine (phù hợp khi chưa chọn engine)
powershell -ExecutionPolicy Bypass -File .\install-to-game.ps1 -Target "D:\Games\NewGame" -Engine All

# Chỉ định engine cụ thể (Unity | Godot | Unreal | Web)
powershell -ExecutionPolicy Bypass -File .\install-to-game.ps1 -Target "D:\Games\MyGodotGame" -Engine Godot

# Chạy thử không ghi file (Dry Run)
powershell -ExecutionPolicy Bypass -File .\install-to-game.ps1 -Target "D:\Games\MyGame" -DryRun
```

### Cách 3 — Chép thủ công
Chỉ cần copy trực tiếp **2 mục** là `AGENTS.md` và thư mục `.agents\` từ kit này dán vào thư mục gốc dự án game của bạn. Antigravity sẽ tự động nạp ngay qua cơ chế progressive disclosure (chỉ đọc phần mô tả nhẹ, chỉ nạp nội dung đầy đủ của đúng skill cần dùng).

---

## Bảng Prompt Song Ngữ Sẵn Dùng (Copy-Paste Ngay)

Kit đi kèm sẵn 2 tài liệu mẫu Prompt đầy đủ **Tiếng Việt & English** (22 tình huống từ làm game mới, thêm tính năng, sửa lỗi, tìm/duyệt 3D Art, bàn giao file 3D ngoài, VFX/âm thanh, tối ưu FPS đến QA/xuất bản và điều phối nhiều agent):
- **[prompt-board.html](./prompt-board.html)** — Nhấp đúp mở thẳng bằng Chrome/Edge (offline): lọc theo tác vụ, chọn **VI / EN / Song ngữ**, điền nhanh ngữ cảnh dự án để tự điền vào prompt và bấm **Copy 1-click**.
- **[PROMPT_PLAYBOOK.md](./PROMPT_PLAYBOOK.md)** — Cẩm nang Markdown đầy đủ để đọc trực tiếp trên GitHub / Antigravity / VS Code.

> Khi cài vào dự án game qua `install-to-game.bat` / `install-to-game.ps1`, cả 2 file này cũng được chép gọn vào `.agents/prompts/` bên trong dự án game của bạn.

## Prompt mẫu nhanh để bắt đầu ngay

| Mục tiêu | Gõ trong Antigravity |
| :--- | :--- |
| **Nhận & đọc dự án game có sẵn** | *"Dùng `studio-adopt-project` đọc toàn bộ dự án này và lập `STUDIO_MAP.md` chỉ ra kiến trúc và các lỗi tồn đọng."* |
| **Lên ý tưởng & làm game mới** | *"Dùng `studio-game-design` thiết kế game [mô tả ý tưởng], chốt GDD rồi dựng bản chơi thử playable slice."* |
| **Tìm & sửa lỗi game** | *"Dùng `studio-bug-hunt-fix` điều tra nguyên nhân gốc và sửa lỗi [mô tả lỗi / log], đảm bảo không làm hỏng hệ thống khác."* |
| **Đánh bóng & tối ưu hiệu năng** | *"Dùng `studio-polish-juice` rà soát game feel, hiệu ứng, âm thanh và các điểm nghẽn hiệu năng rồi cải thiện dần."* |
| **Kiểm thử QA & xuất bản** | *"Dùng `studio-qa-release` kiểm tra checklist trước phát hành và hướng dẫn build/đóng gói cho [Steam / itch.io / Android]."* |
| **Tìm / tạo & hoàn thiện 3D Art (nhà, người, cây, vật thể)** | *"Dùng `studio-3d-art-pipeline` tìm nhiều mẫu 3D free cho [ngôi nhà / cây tre / nhân vật] kèm ảnh so sánh để tôi duyệt trước; nếu không ưng hãy xuất gói hướng dẫn sinh 3D ngoài rồi tối ưu, gắn va chạm/hiệu ứng/animation đưa vào game."* |

---

## Cấu trúc thư mục kit (78 skills + 2 rules)

```text
game-studio-kit/
├── AGENTS.md                       # File điều phối trung tâm của Studio (< 5 KB)
├── PROMPT_PLAYBOOK.md              # Cẩm nang 22+ mẫu Prompt song ngữ (VI & EN)
├── prompt-board.html               # Biểu mẫu Prompt tương tác offline (Copy 1-click)
├── README.md                       # Hướng dẫn này
├── THIRD_PARTY_LICENSES.md         # Ghi nhận bản quyền MIT / Apache-2.0
├── install-to-game.ps1             # Bộ cài 1-click (tự nhận diện engine)
├── install-to-game.bat             # Kéo-thả thư mục dự án game vào để cài
└── .agents/
    ├── skills.json                 # Đăng ký toàn bộ skill-packs cho Antigravity
    ├── rules/
    │   ├── gameplay-architecture.md    # Data-driven, delta-time, tách logic/UI, reset sạch
    │   └── verification-and-quality.md # Minimal diff khi fix bug, không đoán bừa số liệu
    ├── skills/                     # 7 Core Studio Lifecycle Skills (luôn tự động nhận diện)
    │   ├── game-studio-router/     # Tự nhận diện engine/version & định tuyến tối ưu
    │   ├── studio-game-design/     # Thiết kế game, GDD.md & core loop 30s
    │   ├── studio-3d-art-pipeline/ # Tìm nguồn 3D free nhiều mẫu -> duyệt -> sửa/sinh ngoài -> rig/va chạm/hiệu ứng
    │   ├── studio-adopt-project/   # Đọc dự án cũ, tìm tech debt & lập STUDIO_MAP.md
    │   ├── studio-bug-hunt-fix/    # Cô lập nguyên nhân gốc & sửa bug tối thiểu
    │   ├── studio-polish-juice/    # Game feel, VFX/SFX, UI safe-area & tối ưu FPS
    │   └── studio-qa-release/      # Checklist QA, edge-case & phát hành
    └── skill-packs/                # 71 skills phân tách theo gói (nạp on-demand)
        ├── disciplines/ (15)       # AI, audio, camera, feel, input, level, perf, physics, shader, save, UI...
        ├── genres/ (9)             # Platformer, FPS, Roguelike, RPG, Card, Puzzle, Survival, TD, VN
        ├── workflows/ (5)          # prototype-fast, game-docs, game-jam, itch-publish, steam-publish
        ├── unity/ (9)              # C#, ScriptableObjects, Physics, Input, Anim, NavMesh, Tilemap, Build
        ├── godot/ (17)             # 16 skill Godot 4 (GDScript/C#/2D/3D/UI/Audio/Test/Export) + maneki-vfx
        ├── unreal/ (6)             # C++, Blueprints, Enhanced Input, Behavior Trees, Niagara, Packaging
        ├── web/ (8)                # Three.js (3), Phaser (2), PixiJS (1), Ebitengine Go/WASM (1), web-playtest-verify (1)
        └── blender/ (2)            # blender-image-to-3d (scripts + gates) & blender-mcp-game-assets
```

## Phối hợp sẵn với plugin/MCP đã cài trên Antigravity của bạn
Kit này đã được cấu hình sẵn trong `AGENTS.md` và `game-studio-router` để **tự động phối hợp** (không đè lên nhau) với các công cụ toàn cục bạn đã cài:
- **Unity Plugin (`using-unity`)** — 33 skill chính thức từ Unity (URP, UI Toolkit, `unity-cli`, `unity-pipeline`, `craft-game-floors`, IAP, Multiplayer/UGS).
- **Gemini API Plugin** — `gemini-api-cli`, `genie-4-live-world`, `gemini-omni-flash-api`, `gemini-live-api-dev`.
- **Blender MCP** & **Godot MCP** — thao tác trực tiếp trên Editor khi đang mở.
- **Android CLI Plugin** — build & kiểm thử game mobile Android.
