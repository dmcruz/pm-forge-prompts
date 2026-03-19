# install-agents.ps1
# Installs PM Forge Copilot agents into a target project's .github/agents/ folder.
#
# Usage:
#   .\scripts\install-agents.ps1                              # installs to current directory
#   .\scripts\install-agents.ps1 -TargetProject C:\my-project # installs to specified project
#   .\scripts\install-agents.ps1 -List                        # list available agents without installing
#
# Note: If blocked by execution policy, run once as admin:
#   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned

[CmdletBinding()]
param (
    [Parameter(Position = 0)]
    [string]$TargetProject = $PWD,

    [switch]$List
)

# ── Config ────────────────────────────────────────────────────────────────────

$ScriptDir    = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot     = Split-Path -Parent $ScriptDir
$AgentsSource = Join-Path $RepoRoot "agents\copilot"
$DestSubdir   = ".github\agents"

# ── Helpers ───────────────────────────────────────────────────────────────────

function Write-Info    ($msg) { Write-Host "[info]  $msg" -ForegroundColor Cyan }
function Write-Success ($msg) { Write-Host "[done]  $msg" -ForegroundColor Green }
function Write-Warn    ($msg) { Write-Host "[warn]  $msg" -ForegroundColor Yellow }
function Write-Err     ($msg) { Write-Host "[error] $msg" -ForegroundColor Red }

# ── List mode ─────────────────────────────────────────────────────────────────

if ($List) {
    Write-Host ""
    Write-Host "Available PM Forge agents:" -ForegroundColor Cyan
    Write-Host ""
    Get-ChildItem -Path $AgentsSource -Filter "*.agent.md" | Sort-Object Name | ForEach-Object {
        Write-Host "  * $($_.Name)"
    }
    Write-Host ""
    exit 0
}

# ── Validate target project ───────────────────────────────────────────────────

if (-not (Test-Path $TargetProject -PathType Container)) {
    Write-Err "Target directory does not exist: $TargetProject"
    exit 1
}

$TargetProject = Resolve-Path $TargetProject
$DestDir       = Join-Path $TargetProject $DestSubdir

# ── Find agents ───────────────────────────────────────────────────────────────

$AgentFiles = @(Get-ChildItem -Path $AgentsSource -Filter "*.agent.md" | Sort-Object Name)

if ($AgentFiles.Count -eq 0) {
    Write-Err "No agent files found in $AgentsSource"
    exit 1
}

# ── Banner ────────────────────────────────────────────────────────────────────

Write-Host ""
Write-Host "PM Forge — Copilot Agent Installer" -ForegroundColor Cyan
Write-Host "──────────────────────────────────────"
Write-Host "  Source:      $AgentsSource"
Write-Host "  Destination: $DestDir"
Write-Host "  Agents:      $($AgentFiles.Count) found"
Write-Host ""

# ── Create destination ────────────────────────────────────────────────────────

if (-not (Test-Path $DestDir)) {
    New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    Write-Info "Created $DestDir"
}

# ── Install agents ────────────────────────────────────────────────────────────

$Installed = 0
$Skipped   = 0

foreach ($agent in $AgentFiles) {
    $DestFile = Join-Path $DestDir $agent.Name

    if (Test-Path $DestFile) {
        Write-Warn "Already exists, skipping: $($agent.Name)  (delete to reinstall)"
        $Skipped++
    } else {
        Copy-Item -Path $agent.FullName -Destination $DestFile
        Write-Success "Installed: $($agent.Name)"
        $Installed++
    }
}

# ── Summary ───────────────────────────────────────────────────────────────────

Write-Host ""
Write-Host "──────────────────────────────────────"
Write-Host "  Installed: $Installed agent(s)" -ForegroundColor Green
if ($Skipped -gt 0) {
    Write-Host "  Skipped:   $Skipped already present" -ForegroundColor Yellow
}
Write-Host ""
Write-Host "  Next steps:"
Write-Host "  1. Open the agent files in " -NoNewline
Write-Host $DestDir -ForegroundColor Cyan
Write-Host "  2. Customize the project variables in each agent"
Write-Host "  3. In VS Code Copilot Chat, use " -NoNewline
Write-Host "@agent-name" -ForegroundColor Cyan -NoNewline
Write-Host " to invoke"
Write-Host ""
Write-Host "  Available agents:"
foreach ($agent in $AgentFiles) {
    $name = $agent.BaseName -replace "\.agent$", ""
    Write-Host "    * " -NoNewline
    Write-Host "@$name" -ForegroundColor Cyan
}
Write-Host ""
