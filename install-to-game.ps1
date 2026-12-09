<#
.SYNOPSIS
  Install the Antigravity Game Studio Kit into any game project folder.

.DESCRIPTION
  Copies AGENTS.md, .agents/rules/, .agents/skills/ (6 core lifecycle skills),
  and the matching engine/discipline/genre/Blender skill packs into a target
  game project, generating a tailored .agents/skills.json.

  By default (-Engine Auto), detects Unity, Godot, Unreal, or Web (Three.js,
  Phaser, PixiJS, Ebitengine) automatically; falls back to All on empty folders.

.EXAMPLE
  .\install-to-game.ps1 -Target "D:\Games\MyGodotGame"
  .\install-to-game.ps1 -Target "D:\Games\NewGame" -Engine All
  .\install-to-game.ps1 -Target "D:\Games\MyUnityGame" -Engine Unity -NoGenres
#>
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Target,

    [ValidateSet("Auto", "All", "Unity", "Godot", "Unreal", "Web")]
    [string]$Engine = "Auto",

    [switch]$NoBlender,
    [switch]$NoGenres,
    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$KitRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

if ([string]::IsNullOrWhiteSpace($Target)) {
    $Target = Read-Host "Nhap duong dan thu muc du an game (vi du: D:\Games\MyGame)"
}
$Target = $Target.Trim().Trim('"')

if ([string]::IsNullOrWhiteSpace($Target)) {
    Write-Error "Chua cung cap thu muc du an game (-Target)."
    exit 1
}

if (-not (Test-Path $Target)) {
    if ($DryRun) {
        Write-Host "[DryRun] Se tao thu muc dich: $Target" -ForegroundColor Yellow
    } else {
        New-Item -ItemType Directory -Force -Path $Target | Out-Null
        Write-Host "Da tao thu muc moi: $Target" -ForegroundColor Cyan
    }
}

$ResolvedTarget = if (Test-Path $Target) { (Resolve-Path $Target).Path } else { $Target }
$ResolvedKit = (Resolve-Path $KitRoot).Path
if ($ResolvedTarget.TrimEnd('\') -ieq $ResolvedKit.TrimEnd('\')) {
    Write-Error "Thu muc dich khong duoc trung voi thu muc game-studio-kit."
    exit 1
}

function Detect-GameEngine([string]$Dir) {
    if (-not (Test-Path $Dir)) { return @("All") }
    $found = New-Object System.Collections.Generic.List[string]

    # Check project root plus immediate subdirectories (e.g. game/project.godot, client/package.json)
    $scanDirs = New-Object System.Collections.Generic.List[string]
    $scanDirs.Add($Dir)
    Get-ChildItem -Path $Dir -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch '^(\.git|\.agents|node_modules|builds?|dist|out|bin|obj|Library|Temp)$' } |
        ForEach-Object { $scanDirs.Add($_.FullName) }

    foreach ($d in $scanDirs) {
        if ((Test-Path (Join-Path $d "ProjectSettings\ProjectVersion.txt")) -or
            ((Test-Path (Join-Path $d "Assets")) -and (Test-Path (Join-Path $d "ProjectSettings")))) {
            if (-not $found.Contains("Unity")) { $found.Add("Unity") }
        }
        if (Test-Path (Join-Path $d "project.godot")) {
            if (-not $found.Contains("Godot")) { $found.Add("Godot") }
        }
        if (@(Get-ChildItem -Path $d -Filter "*.uproject" -File -ErrorAction SilentlyContinue).Count -gt 0) {
            if (-not $found.Contains("Unreal")) { $found.Add("Unreal") }
        }
        $pkgJson = Join-Path $d "package.json"
        if (Test-Path $pkgJson) {
            $pkgRaw = Get-Content $pkgJson -Raw -ErrorAction SilentlyContinue
            if ($pkgRaw -match '"(three|phaser|pixi\.js)"') {
                if (-not $found.Contains("Web")) { $found.Add("Web") }
            }
        }
        $goMod = Join-Path $d "go.mod"
        if (Test-Path $goMod) {
            $goRaw = Get-Content $goMod -Raw -ErrorAction SilentlyContinue
            if ($goRaw -match 'ebiten') {
                if (-not $found.Contains("Web")) { $found.Add("Web") }
            }
        }
    }

    if ($found.Count -eq 0) {
        return @("All")
    }
    return $found.ToArray()
}

$SelectedEngines = if ($Engine -eq "Auto") { Detect-GameEngine $ResolvedTarget } else { @($Engine) }

# Build ordered list of packs to install
$Packs = New-Object System.Collections.Generic.List[string]
$Packs.Add("disciplines")
$Packs.Add("workflows")
if (-not $NoGenres) { $Packs.Add("genres") }

if ($SelectedEngines -contains "All") {
    $Packs.Add("unity")
    $Packs.Add("godot")
    $Packs.Add("unreal")
    $Packs.Add("web")
} else {
    foreach ($eng in $SelectedEngines) {
        $packKey = $eng.ToLowerInvariant()
        if (-not $Packs.Contains($packKey)) { $Packs.Add($packKey) }
    }
}

if (-not $NoBlender) {
    $Packs.Add("blender")
}

Write-Host ""
Write-Host "=== Antigravity Game Studio Kit Installer ===" -ForegroundColor Cyan
Write-Host "Nguon kit   : $ResolvedKit"
Write-Host "Du an dich  : $ResolvedTarget"
Write-Host "Engine      : $($SelectedEngines -join ', ') (Che do: $Engine)"
Write-Host "Goi skills  : $($Packs -join ', ')"
if ($DryRun) { Write-Host "CHE DO      : DRY RUN (khong ghi file)" -ForegroundColor Yellow }
Write-Host ""

$TargetAgentsDir = Join-Path $ResolvedTarget ".agents"
$TargetRulesDir = Join-Path $TargetAgentsDir "rules"
$TargetSkillsDir = Join-Path $TargetAgentsDir "skills"
$TargetPacksDir = Join-Path $TargetAgentsDir "skill-packs"
$TargetAgentsMd = Join-Path $ResolvedTarget "AGENTS.md"

if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $TargetRulesDir, $TargetSkillsDir, $TargetPacksDir | Out-Null

    # 1. Copy AGENTS.md (backup if an existing different AGENTS.md exists)
    $SrcAgentsMd = Join-Path $ResolvedKit "AGENTS.md"
    if (Test-Path $TargetAgentsMd) {
        $srcHash = (Get-FileHash $SrcAgentsMd -Algorithm SHA256).Hash
        $dstHash = (Get-FileHash $TargetAgentsMd -Algorithm SHA256).Hash
        $firstLine = (Get-Content $TargetAgentsMd -TotalCount 1 -ErrorAction SilentlyContinue)
        $isPreviousKit = ($firstLine -like "# Game Studio Kit*")
        if (($srcHash -ne $dstHash) -and (-not $isPreviousKit)) {
            $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $backup = "$TargetAgentsMd.backup.$stamp"
            Copy-Item $TargetAgentsMd $backup -Force
            Write-Host "[Backup] Da sao luu AGENTS.md cu thanh: $backup" -ForegroundColor Yellow
        }
    }
    Copy-Item $SrcAgentsMd $TargetAgentsMd -Force

    # 2. Copy rules
    Copy-Item (Join-Path $ResolvedKit ".agents\rules\*") $TargetRulesDir -Recurse -Force

    # 3. Copy core studio lifecycle skills
    Get-ChildItem (Join-Path $ResolvedKit ".agents\skills") -Directory | ForEach-Object {
        $dst = Join-Path $TargetSkillsDir $_.Name
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
        Copy-Item $_.FullName $dst -Recurse -Force
    }

    # 4. Copy selected skill packs (and prune unselected kit engine packs if re-installing)
    $knownKitPacks = @("disciplines", "workflows", "genres", "unity", "godot", "unreal", "web", "blender")
    foreach ($kp in $knownKitPacks) {
        if (-not $Packs.Contains($kp)) {
            $stalePack = Join-Path $TargetPacksDir $kp
            if (Test-Path $stalePack) { Remove-Item $stalePack -Recurse -Force }
        }
    }
    $entries = New-Object System.Collections.Generic.List[object]
    $totalPackSkills = 0
    foreach ($pack in $Packs) {
        $srcPack = Join-Path $ResolvedKit ".agents\skill-packs\$pack"
        $dstPack = Join-Path $TargetPacksDir $pack
        if (Test-Path $srcPack) {
            if (Test-Path $dstPack) { Remove-Item $dstPack -Recurse -Force }
            Copy-Item $srcPack $dstPack -Recurse -Force
            $packCount = @(Get-ChildItem $dstPack -Directory).Count
            $totalPackSkills += $packCount
            $entries.Add([PSCustomObject]@{ path = ".agents/skill-packs/$pack" })
        }
    }

    # 5. Write tailored .agents/skills.json
    $skillsJsonObj = [PSCustomObject]@{ entries = $entries }
    $skillsJsonText = $skillsJsonObj | ConvertTo-Json -Depth 4
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText((Join-Path $TargetAgentsDir "skills.json"), $skillsJsonText + "`n", $utf8NoBom)

    # 6. Copy bilingual prompt playbook & offline interactive prompt board into .agents/prompts/
    $TargetPromptsDir = Join-Path $TargetAgentsDir "prompts"
    New-Item -ItemType Directory -Force -Path $TargetPromptsDir | Out-Null
    foreach ($pf in @("PROMPT_PLAYBOOK.md", "prompt-board.html")) {
        $srcPf = Join-Path $ResolvedKit $pf
        if (Test-Path $srcPf) {
            Copy-Item $srcPf (Join-Path $TargetPromptsDir $pf) -Force
        }
    }

    $coreCount = @(Get-ChildItem $TargetSkillsDir -Directory).Count
    $totalSkills = $coreCount + $totalPackSkills

    Write-Host "HOAN TAT! Da cai $totalSkills skills ($coreCount studio core + $totalPackSkills pack skills) + 2 rules + AGENTS.md." -ForegroundColor Green
    Write-Host ""
    Write-Host "Goi y buoc tiep theo khi mo thu muc du an trong Antigravity:" -ForegroundColor Cyan
    Write-Host "  - Du an co san  : 'Hay dung studio-adopt-project de doc va lap ban do du an game nay'"
    Write-Host "  - Lam game moi  : 'Hay dung studio-game-design de thiet ke va dung ban choi thu'"
    Write-Host "  - Sua loi       : 'Hay dung studio-bug-hunt-fix de tim nguyen nhan va sua loi ...'"
    Write-Host "  - Hoan thien    : 'Hay dung studio-polish-juice va studio-qa-release de hoan thien game'"
} else {
    $coreCount = @(Get-ChildItem (Join-Path $ResolvedKit ".agents\skills") -Directory).Count
    $packSkillCount = 0
    foreach ($pack in $Packs) {
        $srcPack = Join-Path $ResolvedKit ".agents\skill-packs\$pack"
        if (Test-Path $srcPack) {
            $packSkillCount += @(Get-ChildItem $srcPack -Directory).Count
        }
    }
    Write-Host "[DryRun] Se cai tong cong $($coreCount + $packSkillCount) skills ($coreCount core + $packSkillCount pack skills), 2 rules, .agents/skills.json va AGENTS.md vao '$ResolvedTarget'." -ForegroundColor Green
}
