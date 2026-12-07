$ErrorActionPreference = "Stop"

$WorkspaceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$GeminiDir = "$env:USERPROFILE\.gemini"
$SkillsTarget = "$GeminiDir\config\skills"
$WorkspaceLink = "$GeminiDir\workspace"

function Remove-SafePath {
    param([string]$Path)
    $Item = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ($null -eq $Item) { return }
    if ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        if ($Item.PSIsContainer) {
            [System.IO.Directory]::Delete($Item.FullName)
        } else {
            [System.IO.File]::Delete($Item.FullName)
        }
    } else {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
}

function Sync-File {
    param([string]$LinkPath, [string]$TargetPath)
    Remove-SafePath -Path $LinkPath
    try {
        New-Item -ItemType SymbolicLink -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
        return "symlink"
    } catch {
        try {
            New-Item -ItemType HardLink -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
            return "hardlink"
        } catch {
            Copy-Item -LiteralPath $TargetPath -Destination $LinkPath -Force
            return "copy"
        }
    }
}

function Sync-Directory {
    param([string]$LinkPath, [string]$TargetPath, [switch]$NoCopyFallback)
    Remove-SafePath -Path $LinkPath
    try {
        New-Item -ItemType SymbolicLink -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
        return "symlink"
    } catch {
        try {
            New-Item -ItemType Junction -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
            return "junction"
        } catch {
            if ($NoCopyFallback) {
                New-Item -ItemType Directory -Force -Path $LinkPath | Out-Null
                foreach ($Sub in @("rules", "templates", "skills", "memory")) {
                    $SrcSub = Join-Path $TargetPath $Sub
                    if (Test-Path -LiteralPath $SrcSub) {
                        Copy-Item -LiteralPath $SrcSub -Destination (Join-Path $LinkPath $Sub) -Recurse -Force
                    }
                }
                return "copy-partial"
            }
            Copy-Item -LiteralPath $TargetPath -Destination $LinkPath -Recurse -Force
            New-Item -ItemType File -Path (Join-Path $LinkPath ".managed-by-my-workspace") -Force | Out-Null
            return "copy"
        }
    }
}

# 0. Kiem tra va chan file chua icon/emoji truoc khi sync (uu tien scripts/check-icons.py)
Write-Host "[INFO] Dang kiem tra icon/emoji trong workspace..."
function Test-WorkingPython {
    param([string]$Cmd)
    if (-not (Get-Command $Cmd -ErrorAction SilentlyContinue)) { return $false }
    try {
        & $Cmd --version *> $null
        return ($LASTEXITCODE -eq 0)
    } catch {
        return $false
    }
}

$CheckerPy = Join-Path $WorkspaceDir "scripts\check-icons.py"
$PyCmd = $null
foreach ($Candidate in @("python3", "python", "py")) {
    if (Test-WorkingPython -Cmd $Candidate) {
        $PyCmd = $Candidate
        break
    }
}

if ($PyCmd -and (Test-Path -LiteralPath $CheckerPy)) {
    & $PyCmd $CheckerPy --all $WorkspaceDir
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} else {
    $IconPattern = '(\uD83C[\uDF00-\uDFFF]|\uD83D[\uDC00-\uDFFF]|\uD83E[\uDC00-\uDEFF]|[\u2600-\u27BF\u231A-\u23FF\u2B50\u2B55\uFE0F\u200D])'
    $ExcludePattern = '\\(\.git|\.agents|memory|node_modules)(\\|$)'
    $TargetExts = @('.md', '.sh', '.ps1', '.py', '.yml', '.yaml', '.json', '.txt')
    $ExactNames = @('.geminiignore', '.gitignore', '.gitattributes', 'pre-commit', 'post-merge')
    $IconHits = New-Object System.Collections.Generic.List[string]

    Get-ChildItem -Path $WorkspaceDir -Recurse -File | Where-Object {
        $InGitHooks = $_.DirectoryName -match '\\\.githooks($|\\)'
        ($_.FullName -notmatch $ExcludePattern) -and
        ($InGitHooks -or ($TargetExts -contains $_.Extension.ToLower()) -or ($ExactNames -contains $_.Name))
    } | ForEach-Object {
        $RelPath = $_.FullName.Replace("$WorkspaceDir\", "")
        $LineNum = 0
        foreach ($Line in (Get-Content -Path $_.FullName -Encoding UTF8)) {
            $LineNum++
            if ($Line -and ($Line -match $IconPattern)) {
                $IconHits.Add("${RelPath}:${LineNum}")
            }
        }
    }

    if ($IconHits.Count -gt 0) {
        Write-Host "[ERROR] Phat hien icon/emoji trong cac file sau (da chan sync):" -ForegroundColor Red
        foreach ($Hit in $IconHits) {
            Write-Host "   - $Hit" -ForegroundColor Red
        }
        Write-Host "[BLOCKED] Hay xoa toan bo icon/emoji roi chay lai .\sync.ps1." -ForegroundColor Red
        exit 1
    }
}
Write-Host "[OK] Khong phat hien icon/emoji."

New-Item -ItemType Directory -Force -Path $SkillsTarget, "$WorkspaceDir\memory\archive" | Out-Null

# 1. Dong bo ~/.gemini/workspace, GEMINI.md & .geminiignore
$WsMode = Sync-Directory -LinkPath $WorkspaceLink -TargetPath $WorkspaceDir -NoCopyFallback
Write-Host "[INFO] Synced workspace ($WsMode): $WorkspaceLink -> $WorkspaceDir"

$RuleMode = Sync-File -LinkPath "$GeminiDir\GEMINI.md" -TargetPath "$WorkspaceDir\GEMINI.md"
Write-Host "[INFO] Synced rules ($RuleMode): $GeminiDir\GEMINI.md"

if (Test-Path -LiteralPath "$WorkspaceDir\.geminiignore") {
    $IgnoreMode = Sync-File -LinkPath "$env:USERPROFILE\.geminiignore" -TargetPath "$WorkspaceDir\.geminiignore"
    Write-Host "[INFO] Synced ignore ($IgnoreMode): $env:USERPROFILE\.geminiignore"
}

# 2. Don cac lien ket hoac ban copy cu do my-workspace quan ly
Get-ChildItem -Path $SkillsTarget -Force -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        Remove-SafePath -Path $_.FullName
    } elseif ($_.PSIsContainer -and (Test-Path -LiteralPath (Join-Path $_.FullName ".managed-by-my-workspace"))) {
        Remove-Item -LiteralPath $_.FullName -Recurse -Force
    }
}

# 3. Quet SKILL.md, lay dung 'name:' tu frontmatter va kiem tra trung ten
$Seen = @{}
$HasConflict = $false

Get-ChildItem -Path "$WorkspaceDir\skills" -Filter "SKILL.md" -Recurse -File | ForEach-Object {
    $SkillDir = $_.Directory.FullName
    $Content = Get-Content -Path $_.FullName -Raw -Encoding UTF8
    $SkillName = $_.Directory.Name

    if ($Content -match '(?ms)^---\r?\n.*?^name:\s*["'']?([^"''\r\n]+?)["'']?\s*$.*?^---') {
        $SkillName = $Matches[1].Trim()
    }

    if ($Seen.ContainsKey($SkillName)) {
        Write-Host "[ERROR] Trung ten skill '/$SkillName':`n  - Da lien ket: $($Seen[$SkillName])`n  - Bi trung voi: $SkillDir" -ForegroundColor Red
        $HasConflict = $true
        return
    }

    $Seen[$SkillName] = $SkillDir
    $SkillMode = Sync-Directory -LinkPath "$SkillsTarget\$SkillName" -TargetPath $SkillDir
    $RelPath = $SkillDir.Replace("$WorkspaceDir\", "")
    Write-Host "[INFO] Synced skill ($SkillMode): /$SkillName -> $RelPath"
}

# 4. Tu dong kich hoat Git hooks (co kiem tra git trong PATH)
if ((Test-Path -LiteralPath "$WorkspaceDir\.githooks") -and (Test-Path -LiteralPath "$WorkspaceDir\.git")) {
    if (Get-Command git -ErrorAction SilentlyContinue) {
        git -C $WorkspaceDir config core.hooksPath .githooks
        Write-Host "[INFO] Enabled git hooks: .githooks/"
    } else {
        Write-Warning "[WARN] Khong tim thay lenh 'git' trong PATH. Hay chay 'git config core.hooksPath .githooks' trong Git Bash."
    }
}

if ($HasConflict) {
    Write-Warning "[WARN] Co skill bi trung ten. Hay xoa hoac doi ten skill trung roi chay lai."
    exit 1
}

Write-Host "[OK] Sync hoan tat. Mo Antigravity va go '/' de kiem tra."
