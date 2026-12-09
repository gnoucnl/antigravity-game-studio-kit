# Antigravity Game Studio — Prompt Playbook (Tiếng Việt & English)

> **Cách dùng nhanh / Quick Use:** Chọn đúng tình huống bên dưới → **Copy** mẫu Tiếng Việt hoặc English → Thay các phần trong dấu `[...]` bằng ngữ cảnh dự án của bạn → Dán vào Antigravity.
> **Mẹo:** Mở kèm file [`prompt-board.html`](./prompt-board.html) bằng trình duyệt (Chrome/Edge) để tìm kiếm, lọc theo giai đoạn, điền sẵn biến và **Copy 1-click** ngay trên giao diện trực quan!

---

## Mục Lục Nhanh / Quick Index

1. [Nhận Dự Án Cũ & Lập Bản Đồ / Adopt Existing Project](#1-nhận-dự-án-cũ--lập-bản-đồ--adopt-existing-project)
2. [Thiết Kế & Làm Game Mới / Design & Build New Game](#2-thiết-kế--làm-game-mới--design--build-new-game)
3. [Thêm Tính Năng & Mở Rộng Game / Add Features & Content](#3-thêm-tính-năng--mở-rộng-game--add-features--content)
4. [Sửa Lỗi, Gỡ Rối & Tái Cấu Trúc An Toàn / Debug, Fix & Safe Refactor](#4-sửa-lỗi-gỡ-rối--tái-cấu-trúc-an-toàn--debug-fix--safe-refactor)
5. [Tạo, Tìm Free, Duyệt & Hoàn Thiện 3D Art / 3D Art Pipeline](#5-tạo-tìm-free-duyệt--hoàn-thiện-3d-art--3d-art-pipeline)
6. [Đánh Bóng, Game Feel, VFX & Âm Thanh / Polish, Feel, VFX & Audio](#6-đánh-bóng-game-feel-vfx--âm-thanh--polish-feel-vfx--audio)
7. [Tối Ưu Hiệu Năng FPS & RAM / Performance Optimization](#7-tối-ưu-hiệu-năng-fps--ram--performance-optimization)
8. [Kiểm Thử QA, Test Tự Động & Xuất Bản / QA, Testing & Release](#8-kiểm-thử-qa-test-tự-động--xuất-bản--qa-testing--release)
9. [Điều Phối Nhiều Tác Nhân / Multi-Agent Orchestration](#9-điều-phối-nhiều-tác-nhân--multi-agent-orchestration)
10. [Prompt Chuyên Biệt Theo Engine / Engine-Specific Prompts](#10-prompt-chuyên-biệt-theo-engine--engine-specific-prompts)
11. [Công Thức Viết Prompt Chuẩn / Golden Prompt Formula](#11-công-thức-viết-prompt-chuẩn--golden-prompt-formula)

---

## 1. Nhận Dự Án Cũ & Lập Bản Đồ / Adopt Existing Project

### 1.1 Khám tổng thể dự án khi mới mở lần đầu (`studio-adopt-project`)

**Tiếng Việt:**
```text
Dùng skill studio-adopt-project để đọc toàn bộ dự án game này (chỉ đọc, chưa sửa code).
1. Nhận diện chính xác engine, phiên bản, cấu trúc scene/script, dữ liệu cấu hình và lệnh build/test.
2. Liệt kê các hệ thống đã chạy được, các phần làm dở, lỗi ẩn hoặc rủi ro kỹ thuật (xếp mức S1-S4 kèm đường dẫn file).
3. Đề xuất kế hoạch ưu tiên để ổn định và hoàn thiện game, sau đó hỏi tôi trước khi lưu bản đồ vào STUDIO_MAP.md.
```

**English:**
```text
Use the studio-adopt-project skill to analyze this existing game project (read-only, do not edit code yet).
1. Fingerprint the exact engine, pinned version, scene/script architecture, data configs, and build/test commands.
2. List working systems, unfinished parts, hidden bugs, and tech debt hotspots (ranked S1-S4 with exact file paths).
3. Propose a prioritized action plan to stabilize and finish the game, then ask before saving STUDIO_MAP.md.
```

### 1.2 Khám sâu 1 phân hệ trước khi sửa/mở rộng

**Tiếng Việt:**
```text
Đọc toàn bộ mã nguồn và dữ liệu liên quan đến hệ thống [TÊN HỆ THỐNG, ví dụ: Câu Cá / Bắn Bi / Kho Đồ / Chiến Đấu].
Tóm tắt rõ:
- Luồng hoạt động từ đầu vào (input) -> xử lý logic -> cập nhật UI -> lưu save.
- Danh sách các file liên quan và điểm phụ thuộc với hệ thống khác.
- Các điểm dễ phát sinh lỗi hoặc khó mở rộng. Chưa sửa file nào cho đến khi tôi chốt hướng làm.
```

**English:**
```text
Inspect all source files and data configs related to the [SYSTEM NAME, e.g., Fishing / Marbles / Inventory / Combat] system.
Summarize clearly:
- End-to-end flow: input -> logic/state -> UI updates -> save/load persistence.
- All involved files and cross-system dependencies.
- Fragile areas or risks before editing. Do not modify any files until I approve the plan.
```

---

## 2. Thiết Kế & Làm Game Mới / Design & Build New Game

### 2.1 Lên ý tưởng & chốt GDD từng bước (`studio-game-design`)

**Tiếng Việt:**
```text
Dùng skill studio-game-design để cùng tôi thiết kế game mới:
- Ý tưởng chính: [MÔ TẢ 1-2 CÂU, ví dụ: game nông trại + câu cá 3D bối cảnh làng quê Việt Nam thập niên 90]
- Thể loại & góc nhìn: [ví dụ: Cozy Open-World góc nhìn thứ 3 / Platformer 2D]
- Engine & nền tảng: [Godot 4 / Unity / Unreal 5 / Web Three.js] cho [PC / Web / Android]

Hãy phỏng vấn từng nhóm quyết định ngắn (mỗi lượt kèm đề xuất tối ưu để tôi chọn nhanh), khóa phạm vi Vertical Slice gọn nhất rồi tổng hợp thành GDD.md trước khi viết code.
```

**English:**
```text
Use the studio-game-design skill to co-design a new game with me:
- Core concept: [1-2 SENTENCE HOOK]
- Genre & camera: [e.g., 3D Cozy Open-World Third-Person / 2D Action Platformer]
- Engine & target platforms: [Godot 4 / Unity / Unreal 5 / Web Three.js] targeting [PC / Web / Android]

Walk me through decisions one focused group at a time with concrete recommendations, lock a tight Vertical Slice scope, and write GDD.md before writing gameplay code.
```

### 2.2 Dựng nhanh bản chơi thử Greybox (`prototype-fast`)

**Tiếng Việt:**
```text
Dùng game-studio-router và prototype-fast để dựng bản chơi thử Greybox cho cơ chế [MÔ TẢ CƠ CHẾ LÕI, ví dụ: di chuyển + nhảy + đánh cận chiến + thắng/thua/chơi lại].
Yêu cầu:
- Dùng hình khối đơn giản để kiểm chứng cảm giác chơi trước, chưa tốn thời gian làm art.
- Tất cả thông số cân bằng (tốc độ, lực nhảy, sát thương, cooldown) phải đưa ra file config/resource để dễ chỉnh.
- Phải có đủ vòng lặp Chơi -> Thắng/Thua -> Bấm chơi lại sạch state.
```

**English:**
```text
Use game-studio-router and prototype-fast to build a greybox playable slice for [CORE MECHANIC, e.g., movement + combat + win/lose/retry loop].
Requirements:
- Use simple placeholder geometry to validate feel first—no heavy art pass yet.
- Expose all tuning values (speed, jump, damage, cooldowns) in external data configs/resources.
- Include a complete Play -> Win/Lose -> Clean Retry loop.
```

---

## 3. Thêm Tính Năng & Mở Rộng Game / Add Features & Content

### 3.1 Thêm 1 tính năng mới hoàn chỉnh (an toàn, không phá tính năng cũ)

**Tiếng Việt:**
```text
Dùng game-studio-router để chọn đúng skill của engine hiện tại, sau đó lập kế hoạch và triển khai tính năng mới: [MÔ TẢ TÍNH NĂNG, ví dụ: hệ thống chế tạo mồi câu / cửa hàng nâng cấp / nhiệm vụ hằng ngày].

Bối cảnh & Yêu cầu:
- Tích hợp với hệ thống đang có: [TÊN HỆ THỐNG LIÊN QUAN, ví dụ: GameManager, SaveManager, VillageHUD]
- Đầu vào / thao tác người chơi: [ví dụ: bấm phím E tại bàn chế tạo, chọn công thức, trừ nguyên liệu]
- Kết quả mong muốn & trạng thái lưu Save: [ví dụ: lưu vào file save và tương thích save cũ]
- Ràng buộc: giữ nguyên kiến trúc dự án, tách logic khỏi UI bằng signal/event, đưa thông số ra data config.

Bước 1: Đọc các file liên quan và trình kế hoạch ngắn (danh sách file sẽ sửa/tạo) để tôi duyệt.
Bước 2: Sau khi tôi duyệt, triển khai + chạy test kiểm tra không gây lỗi cho tính năng cũ.
```

**English:**
```text
Use game-studio-router to load the matching engine skills, then plan and implement a new feature: [FEATURE DESCRIPTION, e.g., bait crafting / upgrade shop / daily quests].

Context & Requirements:
- Integrates with existing systems: [RELATED SYSTEMS, e.g., GameManager, SaveManager, HUD]
- Player flow & controls: [e.g., press E at workbench, select recipe, consume materials]
- Persistence: [must serialize cleanly and remain backward-compatible with existing saves]
- Constraints: follow existing architecture, decouple logic from UI via signals/events, keep tuning knobs data-driven.

Step 1: Inspect relevant files and present a concise plan (exact files to create/edit) for my approval.
Step 2: After approval, implement and run verification tests to confirm zero regressions.
```

### 3.2 Chỉnh sửa / nâng cấp 1 cơ chế đã có

**Tiếng Việt:**
```text
Tôi muốn điều chỉnh cơ chế [TÊN CƠ CHẾ, ví dụ: độ khó kéo cá / tốc độ đạp xe / luật bắn bi] trong dự án này:
- Hiện tại đang hoạt động như sau: [MÔ TẢ HÀNH VI HIỆN TẠI]
- Tôi muốn đổi thành: [MÔ TẢ HÀNH VI MỚI MONG MUỐN]
- File liên quan (nếu biết): [ĐƯỜNG DẪN FILE HOẶC "tự tìm"]

Hãy kiểm tra mọi chỗ gọi liên quan và test hiện có, đề xuất thay đổi gọn nhất rồi thực hiện và xác minh lại toàn bộ test.
```

**English:**
```text
I want to adjust the [MECHANIC NAME, e.g., fishing tension curve / vehicle handling / combat combo] mechanic:
- Current behavior: [DESCRIBE CURRENT BEHAVIOR]
- Desired behavior: [DESCRIBE NEW BEHAVIOR]
- Relevant files (if known): [FILE PATHS OR "locate automatically"]

Check all callers and existing tests, propose the cleanest minimal update, implement it, and re-run verification.
```

---

## 4. Sửa Lỗi, Gỡ Rối & Tái Cấu Trúc An Toàn / Debug, Fix & Safe Refactor

### 4.1 Sửa 1 lỗi cụ thể / Crash / Sai logic (`studio-bug-hunt-fix`)

**Tiếng Việt:**
```text
Dùng skill studio-bug-hunt-fix để điều tra và sửa lỗi sau:
- Hiện tượng lỗi: [MÔ TẢ RÕ LỖI XẢY RA GÌ]
- Các bước tái hiện: [VÀO SCENE NÀO -> BẤM GÌ -> XẢY RA LỖI]
- Kết quả đúng phải là: [MONG ĐỢI]
- Log lỗi / Stack trace (nếu có):
[DÁN LOG LỖI VÀO ĐÂY]

Yêu cầu nghiêm ngặt:
1. Chỉ rõ nguyên nhân gốc (file + dòng + cơ chế gây lỗi) trước khi sửa.
2. Chỉ sửa phần tối thiểu nhất (minimal diff), KHÔNG refactor lan sang chỗ khác, KHÔNG dùng try/catch nuốt lỗi.
3. Chạy lại toàn bộ test/build kiểm tra regression và báo rõ phần đã xác minh vs phần tôi cần test tay.
```

**English:**
```text
Use the studio-bug-hunt-fix skill to diagnose and fix this bug:
- Symptom: [WHAT IS BROKEN]
- Repro steps: [SCENE -> INPUT SEQUENCE -> FAILURE]
- Expected behavior: [WHAT SHOULD HAPPEN]
- Error log / stack trace (if any):
[PASTE LOG HERE]

Strict rules:
1. Identify the exact root cause (file + line + mechanism) before editing.
2. Apply the minimal safe diff only—no unrelated refactoring and no silent error-swallowing fallbacks.
3. Run tests/checks for regressions and clearly separate verified results from manual playtest checks.
```

### 4.2 Sửa lỗi Vật lý & Va chạm (`studio-bug-hunt-fix` + `physics-tuning`)

**Tiếng Việt:**
```text
Dùng studio-bug-hunt-fix kết hợp physics-tuning và skill vật lý của engine để sửa lỗi va chạm/chuyển động:
- Vấn đề gặp phải: [ví dụ: nhân vật xuyên qua tường nhà / bi bắn mạnh bị bay xuyên biên / kẹt ở cửa / giật lag khi di chuyển]
- Hệ thống / file liên quan: [TÊN HỆ THỐNG HOẶC FILE]

Kiểm tra kỹ: fixed timestep vs render loop, collision layers/masks, tunneling ở tốc độ cao, và kích thước collider. Trình bày nguyên nhân gốc rồi sửa tối thiểu và kiểm chứng.
```

**English:**
```text
Use studio-bug-hunt-fix paired with physics-tuning and our engine's physics skill to fix this physics/collision issue:
- Issue: [e.g., player clips through walls / high-speed projectile tunnels / doorway snag / movement jitter]
- System / files: [SYSTEM OR FILE PATHS]

Audit fixed vs render timestep, collision layers/masks, tunneling, and collider geometry. Explain root cause, apply the minimal fix, and verify.
```

### 4.3 Sửa lỗi UI / HUD / Màn hình các tỷ lệ (`studio-bug-hunt-fix` + `game-ui-ux`)

**Tiếng Việt:**
```text
Dùng studio-bug-hunt-fix và game-ui-ux để sửa lỗi giao diện:
- Màn hình / Popup gặp lỗi: [ví dụ: Kho đồ / Cửa hàng / HUD câu cá / Menu cài đặt]
- Mô tả lỗi: [ví dụ: nút bị che khuất ở màn 1280x720 / bấm chuột xuyên qua UI xuống game / không đóng được bằng ESC / chữ tràn khung]

Kiểm tra anchor, margin safe-area, chặn sự kiện chuột (`mouse_filter` / raycast target) và điều hướng bàn phím/tay cầm. Sửa gọn và kiểm tra không ảnh hưởng UI khác.
```

**English:**
```text
Use studio-bug-hunt-fix and game-ui-ux to fix this UI/HUD defect:
- Screen / Panel: [e.g., Inventory / Shop / Fishing HUD / Pause Menu]
- Issue: [e.g., clipped at 1280x720 / click passes through UI to gameplay / ESC doesn't close / text overflow]

Check anchors, safe-area margins, input/raycast consumption, and keyboard/gamepad focus navigation. Apply a clean fix without breaking sibling screens.
```

### 4.4 Sửa lỗi Save/Load hoặc Co-op Multiplayer (`studio-bug-hunt-fix` + `save-systems`)

**Tiếng Việt:**
```text
Dùng studio-bug-hunt-fix và [save-systems / godot-multiplayer] để xử lý lỗi:
- Mô tả: [ví dụ: lưu game bị mất dữ liệu khi tắt đột ngột / nhập mã save lỗi làm crash / người chơi 2 không thấy hành động của Host]
- Yêu cầu: đảm bảo tương thích ngược với dữ liệu save cũ, kiểm tra tính toàn vẹn dữ liệu đầu vào và viết/chạy test kiểm chứng vòng lặp lưu-tải (hoặc sync).
```

**English:**
```text
Use studio-bug-hunt-fix and [save-systems / engine multiplayer skill] to fix this issue:
- Description: [e.g., save file corruption on crash / invalid save code crashes / remote player state desync]
- Requirements: preserve backward compatibility with older saves, validate untrusted input cleanly, and verify with automated round-trip or sync tests.
```

### 4.5 Tái cấu trúc / Tách nhỏ file quá lớn an toàn (Safe Refactor)

**Tiếng Việt:**
```text
File [ĐƯỜNG DẪN FILE, ví dụ: game/scripts/ui/VillageHUD.gd] hiện quá dài và khó bảo trì.
Hãy lập kế hoạch tách gọn theo từng trách nhiệm rõ ràng mà KHÔNG thay đổi bất kỳ hành vi game, tên signal hay API công khai nào.
1. Trình sơ đồ tách file và rủi ro trước để tôi duyệt.
2. Thực hiện từng bước nhỏ, chạy lại toàn bộ test sau mỗi bước để đảm bảo 100% pass.
```

**English:**
```text
The file [FILE PATH] has grown too large to maintain cleanly.
Plan a modular split by clear responsibility WITHOUT changing any runtime behavior, signal names, or public APIs.
1. Present the proposed module split and risk check for my approval first.
2. Refactor incrementally and re-run the full test suite after each step to guarantee zero regressions.
```

---

## 5. Tạo, Tìm Free, Duyệt & Hoàn Thiện 3D Art / 3D Art Pipeline

### 5.1 Tạo hoặc thay mới 1 Ngôi Nhà / Công Trình 3D (`studio-3d-art-pipeline`)

**Tiếng Việt:**
```text
Dùng skill studio-3d-art-pipeline để tạo/thay mới mô hình 3D: [MÔ TẢ NGÔI NHÀ, ví dụ: Nhà ngói 3 gian làng quê Việt Nam thập niên 90 có hiên trước và đi được vào trong].
- Phong cách: [ví dụ: Stylized ấm áp / Chibi / Low-poly PBR khớp với Xóm Nhỏ 1995]
- Kích thước mục tiêu: [ví dụ: rộng 9m × sâu 6m × cao 4.5m]
- Yêu cầu trong game: [đi được vào bên trong / có va chạm tường -colonly mở sẵn cửa / có điểm neo SOCKET_door, SOCKET_lamp]

QUY TRÌNH BẮT BUỘC:
1. Tìm trước trên các kho FREE (Poly Pizza, Sketchfab, Poly Haven, Quaternius/Kenney) và báo cáo 3-6 mẫu kèm ảnh preview + license + số poly để tôi so sánh và chọn.
2. DỪNG CHỜ TÔI DUYỆT mẫu (hoặc duyệt bản chỉnh sửa 4 góc trong Blender) trước khi tối ưu và đưa vào game.
3. Nếu không có mẫu free nào hợp, xuất gói hướng dẫn + prompt 2D để tôi tự sinh 3D bằng công cụ ngoài rồi đưa lại cho bạn làm tiếp.
```

**English:**
```text
Use the studio-3d-art-pipeline skill to create/replace a 3D building: [BUILDING DESCRIPTION, e.g., 1990s Vietnamese countryside tiled-roof house with porch and walkable interior].
- Art style: [e.g., warm stylized PBR / chibi matching the project]
- Target dimensions: [e.g., 9m W x 6m D x 4.5m H]
- In-game requirements: [walkable interior / clean wall colliders with open doorways / SOCKET_door & SOCKET_lamp empties]

MANDATORY GATES:
1. Search FREE libraries first (Poly Pizza, Sketchfab, Poly Haven, Quaternius/Kenney) and present 3-6 candidates with previews, licenses, and poly counts for comparison.
2. STOP for my visual approval before optimizing or exporting into the game.
3. If no free candidate fits, give me an External 3D Generation Handoff pack (2D prompt + free tool guide + return path) so I can generate it externally and hand it back.
```

### 5.2 Tạo hoặc thay mới 1 Nhân Vật 3D có Xương & Hoạt Ảnh (`studio-3d-art-pipeline`)

**Tiếng Việt:**
```text
Dùng skill studio-3d-art-pipeline để tạo/nâng cấp nhân vật 3D: [MÔ TẢ NHÂN VẬT, ví dụ: Bà bán tạp hóa Cô Tư mặc áo bà ba khăn rằn / Nhân vật chính Chibi nam].
- Phong cách & chiều cao: [ví dụ: Chibi stylized cao 1.35m, tỷ lệ đầu-thân 1:3]
- Tư thế dựng: A-Pose hoặc T-Pose chuẩn để gắn xương.
- Bộ hoạt ảnh cần có trong game: [ví dụ: Idle, Walk, Run, Jump, Wave, hoặc khớp đúng 13 animation của CharacterRigAdapter]

QUY TRÌNH BẮT BUỘC:
1. Tìm nhiều mẫu free có sẵn rig/animation để tôi so sánh trước.
2. Nếu không ưng, lập gói hướng dẫn tạo ảnh concept T-Pose/A-Pose + sinh 3D ngoài (TRELLIS.2 / Hunyuan3D) + Auto-Rig (AccuRIG / Mixamo / UniRig).
3. Chỉ sau khi tôi duyệt dáng 4 góc và kiểm tra khung hình chuyển động không rách lưới mới tối ưu và đưa vào game.
```

**English:**
```text
Use the studio-3d-art-pipeline skill to create/upgrade a 3D character: [CHARACTER DESCRIPTION].
- Style & height: [e.g., stylized chibi, 1.35m tall]
- Rigging pose: clean symmetrical A-Pose or T-Pose.
- Required in-game animations: [e.g., Idle, Walk, Run, Jump, Wave, or match the project's existing AnimationLibrary]

MANDATORY GATES:
1. Search multiple free rigged/animated candidates first for comparison.
2. If none fit, provide the External 3D Handoff pack (T-Pose/A-Pose 2D concept prompt + TRELLIS.2/Hunyuan3D + AccuRIG/Mixamo/UniRig steps).
3. Wait for my visual approval (4 angles + animation frame strip) before optimizing and importing into the game.
```

### 5.3 Tạo Cây Cối / Thiên Nhiên có Gió Lay & Va Chạm (`studio-3d-art-pipeline`)

**Tiếng Việt:**
```text
Dùng skill studio-3d-art-pipeline để tìm/tạo mô hình cây cối 3D: [TÊN LOẠI CÂY, ví dụ: Bụi tre làng Việt Nam / Cây đa cổ thụ / Cây chuối / Hoa sen].
- Phong cách & kích thước: [ví dụ: Stylized nhẹ nhàng, cao 6m-8m, tối đa 3.000 tris]
- Yêu cầu kỹ thuật vào game:
  * Chờ tôi duyệt nhiều mẫu free (hoặc bản sửa/sinh ngoài) trước khi tối ưu.
  * Gắn va chạm thân gốc (-convcolonly), không chặn tán lá phía trên.
  * Tô Vertex Color (gốc = 0, ngọn/lá = 1) để chạy mượt với shader gió (wind_sway.gdshader) và có LOD1.
```

**English:**
```text
Use the studio-3d-art-pipeline skill to source/create 3D foliage: [PLANT/TREE TYPE, e.g., bamboo cluster / banyan tree / banana tree].
- Style & size: [e.g., stylized foliage, 6-8m tall, max 3,000 tris]
- In-game technical requirements:
  * Present multiple free options (or external handoff) for my approval BEFORE optimizing.
  * Add trunk-only collision (-convcolonly / COL_), keeping foliage canopy non-blocking.
  * Paint Vertex Colors (0 at base -> 1 at leaf tips) for wind sway shader compatibility + LOD1.
```

### 5.4 Đưa file 3D bạn tự sinh từ công cụ ngoài cho AI làm tiếp (Phase 3 -> Phase 5)

**Tiếng Việt:**
```text
Dùng skill studio-3d-art-pipeline (bắt đầu từ Phase 3: Intake & Finishing) cho mẫu 3D tôi vừa sinh bên ngoài tại:
[ĐƯỜNG DẪN FILE, ví dụ: E:\the-little-hamlet\imports_raw\nha_ba_gian.glb]

Mục đích đưa vào game: [ví dụ: thay thế nhà số 1 trong làng, cao 4.5m, đi vào được bên trong]
1. Đưa vào Blender kiểm tra tổng thể (số poly, UV, texture, normal, xương nếu có) và chụp 4 góc để tôi duyệt kế hoạch tối ưu trước.
2. Sau khi tôi duyệt: tối ưu poly + tạo LOD, chỉnh màu/vật liệu đồng bộ với game, gắn va chạm vật lý, điểm neo tương tác, hiệu ứng/animation (nếu có) rồi xuất .glb đưa vào game và kiểm tra không còn lỗi.
```

**English:**
```text
Use studio-3d-art-pipeline (starting at Phase 3: External Model Intake & Finishing) for my externally generated 3D model at:
[FILE PATH, e.g., imports_raw/village_house.glb]

Target in-game role: [e.g., replace House #1, 4.5m tall, walkable interior]
1. Load into Blender, run diagnostics (tris, UVs, textures, normals, skeleton if any), render 4 angles, and present the optimization plan for my approval first.
2. After approval: optimize/decimate + LODs, align materials with the game's art style, add physics colliders, sockets, effects/animations, export .glb into the project, and verify zero import/runtime errors.
```

### 5.5 Sửa nhanh 1 model 3D đang bị lỗi trong game

**Tiếng Việt:**
```text
Dùng studio-3d-art-pipeline kết hợp blender-mcp-game-assets để sửa lỗi model 3D tại [ĐƯỜNG DẪN FILE .glb/.fbx/.blend]:
- Lỗi đang gặp trong game: [ví dụ: bị mất texture / null material / nhân vật bị ngược hướng / gốc tọa độ lơ lửng / xuyên va chạm / quá nặng FPS]
Hãy chụp hiện trạng, sửa đúng lỗi trong Blender, kiểm tra lại bằng render & trong game mà không làm hỏng bản gốc.
```

**English:**
```text
Use studio-3d-art-pipeline and blender-mcp-game-assets to fix the 3D asset at [ASSET PATH]:
- In-game defect: [e.g., missing textures / null material / facing backward / floating origin / broken collision / too high poly]
Inspect, fix cleanly in Blender without overwriting raw backups, re-export, and verify in-engine.
```

---

## 6. Đánh Bóng, Game Feel, VFX & Âm Thanh / Polish, Feel, VFX & Audio

### 6.1 Vòng đánh bóng tổng thể một tính năng hoặc toàn game (`studio-polish-juice`)

**Tiếng Việt:**
```text
Dùng skill studio-polish-juice kết hợp game-feel để đánh bóng khu vực/tính năng: [TÊN TÍNH NĂNG HOẶC "toàn bộ vòng lặp chính"].
Hãy rà soát và đề xuất nâng cấp theo thứ tự tác động cao nhất:
1. Cảm giác điều khiển & phản hồi va chạm (hit-stop, rung camera có bật/tắt, particle theo mức độ sự kiện).
2. Độ sống động bối cảnh (hạt nền môi trường, ánh sáng, chuyển cảnh mượt, HUD cách lề an toàn).
3. Âm thanh còn thiếu hoặc bị đơn điệu.
Trình danh sách nâng cấp ngắn gọn để tôi chọn mục làm trước, sau đó triển khai giữ mọi thông số trong config và test không regression.
```

**English:**
```text
Use studio-polish-juice and game-feel to run a polish pass on [FEATURE OR "the core gameplay loop"].
Audit and prioritize high-impact upgrades:
1. Kinesthetics & impact feedback (hit-stop, accessible camera shake, tiered hit/event particles).
2. Environmental life & UI clarity (ambient particles, lighting/transitions, safe-area HUD margins).
3. Missing or repetitive audio feedback.
Present a prioritized checklist for me to pick first, then implement data-driven changes and verify zero regressions.
```

### 6.2 Tạo hiệu ứng VFX đẹp mắt (Godot 4 `maneki-vfx` / Shader)

**Tiếng Việt:**
```text
Dùng skill [maneki-vfx (nếu Godot 4) / shader-programming] để thiết kế hiệu ứng VFX: [MÔ TẢ HIỆU ỨNG, ví dụ: tia nước tung tóe khi cá đớp mồi / tia lửa va chạm khi bắn bi trúng / vòng hào quang Highlight / lá tre rơi trong gió].
- Phong cách: [ví dụ: toon / anime / painterly / cozy]
- Tích hợp vào sự kiện game: [TÊN HÀM / SIGNAL KÍCH HOẠT]
Hãy kiểm tra trực quan kết quả trước khi chốt và gắn mượt vào code game (nhớ tối ưu warm-up shader tránh khựng frame đầu).
```

**English:**
```text
Use [maneki-vfx (for Godot 4) / shader-programming] to author a polished VFX effect: [EFFECT DESCRIPTION, e.g., water splash on fish bite / marble impact sparks / highlight aura / drifting leaves].
- Visual style: [e.g., toon / anime / painterly / cozy]
- Trigger hook: [FUNCTION OR SIGNAL NAME]
Validate and visually inspect the rendered effect before wiring it into gameplay (including shader warm-up to prevent first-use hitches).
```

### 6.3 Nâng cấp hệ thống Âm thanh, SFX Pool & BGM (`audio-design` + `godot-audio` / `gemini-api-cli`)

**Tiếng Việt:**
```text
Dùng audio-design và [godot-audio / skill audio của engine] để nâng cấp hệ thống âm thanh trong dự án:
- Mục tiêu: [ví dụ: tạo pool nhiều AudioStreamPlayer để SFX không ngắt nhau, tách bus Master/Music/SFX/Ambience, thêm biến thiên pitch nhẹ chống nhàm, và thêm nhạc nền BGM êm dịu].
- (Tùy chọn) Nếu cần tạo thử file nhạc nền hoặc âm thanh mẫu, gợi ý cách tạo bằng plugin gemini-api hoặc nguồn CC0 trước khi tích hợp.
Lập kế hoạch gọn trước khi chỉnh sửa AudioManager và HUD âm lượng.
```

**English:**
```text
Use audio-design and our engine's audio skill to upgrade the game's audio system:
- Goals: [e.g., multi-voice SFX pooling so sounds don't cut off, Master/Music/SFX/Ambience buses with sliders, subtle pitch/volume variation, and looping ambient/BGM support].
- (Optional) Suggest generating prototype tracks via the gemini-api plugin or CC0 audio packs before wiring them in.
Present a short plan before modifying AudioManager and settings UI.
```

---

## 7. Tối Ưu Hiệu Năng FPS & RAM / Performance Optimization

### 7.1 Quét điểm nghẽn hiệu năng thực tế (`performance-optimization`)

**Tiếng Việt:**
```text
Dùng skill performance-optimization để phân tích điểm nghẽn hiệu năng cho [TOÀN BỘ DỰ ÁN / KHU VỰC BỊ LAG, ví dụ: cảnh làng có nhiều nhà và cây / bản Web HTML5].
1. Quét CPU hot-loop (Update / _process / _physics_process / Tick), cấp phát bộ nhớ mỗi frame, tìm node lặp lại, draw call, overdraw và kích thước texture.
2. KHÔNG bịa số liệu FPS/ms — mục nào chưa có dữ liệu profiler thực tế hãy ghi rõ NOT ASSESSED.
3. Xếp hạng top 5 tối ưu dễ làm nhất với mức cải thiện lớn nhất để tôi duyệt triển khai từng mục.
```

**English:**
```text
Use performance-optimization to audit bottlenecks in [ENTIRE PROJECT / SPECIFIC LAGGY AREA, e.g., village scene / Web HTML5 build].
1. Scan hot loops (Update/_process/_physics_process/Tick), per-frame allocations, repeated lookups, draw calls, overdraw, and texture/audio memory.
2. NEVER fabricate FPS or millisecond metrics—mark unmeasured budgets explicitly as NOT ASSESSED.
3. Rank the top 5 highest-impact, lowest-risk optimizations for my approval before implementing.
```

---

## 8. Kiểm Thử QA, Test Tự Động & Xuất Bản / QA, Testing & Release

### 8.1 Viết thêm bộ test tự động cho hệ thống mới / dễ lỗi

**Tiếng Việt:**
```text
Dùng [godot-gdscript-headless-testing / skill test của engine] để viết bộ test tự động (deterministic, chạy headless không cần mở editor) cho hệ thống [TÊN HỆ THỐNG].
Bao phủ đầy đủ:
- Các luồng bình thường (happy path).
- Các trường hợp biên & dễ lỗi (giá trị 0/âm, spam nút, save hỏng, reset khi chơi lại).
Chạy ngay toàn bộ bộ test (cả test cũ lẫn test mới) và báo cáo số lượng pass/fail chính xác.
```

**English:**
```text
Use [godot-gdscript-headless-testing / engine testing skill] to add deterministic headless automated tests for [SYSTEM NAME].
Cover:
- Core happy paths.
- Edge cases & failure modes (zero/negative values, rapid input spam, corrupted save fallback, clean retry reset).
Run both new and existing test suites and report exact pass/fail counts.
```

### 8.2 Kiểm thử tổng thể QA & chuẩn bị phát hành (`studio-qa-release`)

**Tiếng Việt:**
```text
Dùng skill studio-qa-release (kết hợp [godot-export / unity-build-pipeline / unreal-packaging / itch-publish / steam-publish]) để đánh giá độ sẵn sàng phát hành phiên bản [vX.Y] cho nền tảng [Windows / Web PWA / Android / itch.io / Steam].
1. Chạy kiểm tra build sạch + toàn bộ test tự động.
2. Đi qua từng mục checklist QA (vòng lặp thắng/thua/chơi lại, tạm dừng, Alt-Tab, đổi độ phân giải, lưu/tải game, dung lượng build, tắt cheat/log debug).
3. Báo rõ kết luận: READY TO SHIP / NEEDS FIXES / PARTIALLY VERIFIED và liệt kê đúng các mục tôi cần chơi thử bằng tay trên bản build xuất ra.
```

**English:**
```text
Use studio-qa-release (paired with [godot-export / unity-build-pipeline / unreal-packaging / itch-publish / steam-publish]) to assess release readiness for [vX.Y] on [Windows / Web PWA / Android / itch.io / Steam].
1. Run clean build checks and the full automated test suite.
2. Walk through the QA checklist (complete game loop, pause/resume, focus loss, aspect ratios, save/load integrity, build size, debug flags stripped).
3. Deliver an honest verdict (READY TO SHIP / NEEDS FIXES / PARTIALLY VERIFIED) listing exact checks requiring manual playtesting on the exported build.
```

---

## 9. Điều Phối Nhiều Tác Nhân / Multi-Agent Orchestration

### 9.1 Chia việc song song cho tác vụ lớn (Subagents)

**Tiếng Việt:**
```text
Tôi muốn hoàn thiện tính năng lớn: [MÔ TẢ TÍNH NĂNG / MILESTONE].
Hãy chia việc rõ ràng và dùng subagent song song (mỗi agent phụ trách phạm vi tách biệt không đụng file nhau):
- Agent 1 (Nghiên cứu & Kiểm lỗi): đọc kiến trúc hiện có, xác định ràng buộc và rủi ro.
- Agent 2 (Triển khai Logic & Data): xây dựng hệ thống dữ liệu và gameplay theo chuẩn data-driven.
- Agent 3 (QA & Test): viết test tự động và rà soát edge cases / regression.

Tổng hợp kế hoạch chung ngắn gọn để tôi duyệt trước khi các agent ghi sửa file dự án.
```

**English:**
```text
I want to deliver a larger milestone: [MILESTONE / FEATURE DESCRIPTION].
Decompose into clean, non-overlapping subagent tracks in parallel:
- Agent 1 (Research & Architecture): inspect existing codebase constraints and integration points.
- Agent 2 (Core Logic & Data): design/implement data-driven gameplay systems.
- Agent 3 (QA & Verification): author edge-case tests and audit for regressions.

Synthesize a concise unified plan for my approval before applying code edits.
```

### 9.2 Đánh giá chéo (Review độc lập trước khi chốt bản release)

**Tiếng Việt:**
```text
Hãy đóng vai 2 góc nhìn độc lập để rà soát các thay đổi vừa làm trong [DANH SÁCH FILE HOẶC TÍNH NĂNG]:
1. Góc nhìn Lead Programmer: tìm bug tiềm ẩn, rò rỉ bộ nhớ, race condition, phá tương thích save/multiplayer.
2. Góc nhìn Game Designer & QA: tìm chỗ gây khó hiểu cho người chơi, dễ bị kẹt (softlock), hoặc thiếu phản hồi thị giác/âm thanh.
Chỉ báo các vấn đề thực sự đáng sửa kèm mức độ ưu tiên S1-S4.
```

**English:**
```text
Review the recent changes in [FILES OR FEATURE] from two independent perspectives:
1. Lead Programmer: spot hidden bugs, memory/signal leaks, race conditions, or save/multiplayer breakage.
2. Game Designer & QA: spot player confusion, softlocks, awkward pacing, or missing visual/audio feedback.
Report only real, actionable issues ranked S1-S4.
```

---

## 10. Prompt Chuyên Biệt Theo Engine / Engine-Specific Prompts

### Godot 4 (+ `godot` MCP + `maneki-vfx`)
* **Tiếng Việt:** `Dùng game-studio-router nạp đúng skill Godot 4 (và godot MCP nếu Editor đang mở) để [TÁC VỤ]. Tuân thủ đúng phiên bản Godot trong project.godot và renderer đang dùng (ví dụ GL Compatibility), chạy lại các file tests/test_*.gd sau khi sửa.`
* **English:** `Use game-studio-router to load the matching Godot 4 skills (and live godot MCP if open) to [TASK]. Strictly match the pinned version and renderer in project.godot, then re-run headless tests/test_*.gd after edits.`

### Unity (+ plugin chính thức `using-unity`)
* **Tiếng Việt:** `Đọc skill using-unity trước (kết hợp gói unity trong .agents/skill-packs/unity/) để [TÁC VỤ]. Tôn trọng phiên bản Unity trong ProjectSettings/ProjectVersion.txt và render pipeline hiện tại (URP/Built-in), dùng unity-cli / unity-pipeline nếu Editor đang chạy.`
* **English:** `Consult the official using-unity skill first (paired with .agents/skill-packs/unity/) to [TASK]. Respect the pinned Unity version and active render pipeline (URP/Built-in), and prefer unity-cli / unity-pipeline when the Editor is live.`

### Unreal Engine 5
* **Tiếng Việt:** `Dùng game-studio-router nạp gói unreal phù hợp để [TÁC VỤ] (phân tách rõ phần nên viết C++ vs Blueprint). Kiểm tra EngineAssociation trong file .uproject trước khi dùng API mới.`
* **English:** `Use game-studio-router to load the matching Unreal 5 skills to [TASK] (clearly separating C++ core logic vs Blueprint hooks). Verify EngineAssociation in *.uproject before using version-specific APIs.`

### Web Game 2D/3D (Three.js / Phaser / PixiJS / Ebitengine WASM)
* **Tiếng Việt:** `Dùng game-studio-router nạp skill Web phù hợp để [TÁC VỤ], sau đó dùng web-playtest-verify chạy build kiểm tra lỗi console, khung hình và vòng lặp chơi-thua-chơi lại ngay trên trình duyệt.`
* **English:** `Use game-studio-router to load the matching Web engine skills to [TASK], then run web-playtest-verify to validate the build, zero console errors, canvas rendering, and play-retry loop in browser.`

---

## 11. Công Thức Viết Prompt Chuẩn / Golden Prompt Formula

Khi tự viết prompt mới, chỉ cần đủ **4 mảnh ghép** là AI thực thi chính xác gấp 3 lần:

1. **Skill / Mục tiêu (`Làm gì`):** Nêu tên skill (nếu muốn ép quy trình) + mục tiêu cụ thể.
2. **Ngữ cảnh (`Ở đâu`):** Tên hệ thống, đường dẫn file, hoặc mô tả hành vi hiện tại vs mong muốn.
3. **Ràng buộc (`Không được làm gì`):** Ví dụ *"không phá save cũ"*, *"chờ tôi duyệt trước khi sửa"*, *"giữ nguyên phong cách 1995"*.
4. **Định nghĩa hoàn thành (`Kiểm chứng bằng gì`):** Ví dụ *"chạy pass 4 bộ test headless"*, *"chụp 4 góc trong Blender"*, *"xuất `.glb` có `-colonly` không lỗi import"*.
