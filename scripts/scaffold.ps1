<#
Create the continuity notes in a project. Never overwrites a file that exists.

  .\scaffold.ps1 -Project <folder> [-Part app,api] [-Server] [-Branch main] [-Name "My project"]

  -Part     also create <name>\AGENTS.md for each name
  -Server   also create SERVER-CHANGES.md (for projects with a live system)
  -Branch   the main branch named in the notes (default: the repo's current branch, else main)
  -Name     the project name in START-HERE.md (default: the folder's name)
#>
param(
  [Parameter(Mandatory = $true)][string]$Project,
  [string[]]$Part = @(),
  [switch]$Server,
  [string]$Branch = "",
  [string]$Name = ""
)
$ErrorActionPreference = "Stop"

$templates = Join-Path $PSScriptRoot "..\templates"
if (-not (Test-Path $Project -PathType Container)) { throw "Not a folder: $Project" }
$Project = (Resolve-Path $Project).Path

if (-not $Name) { $Name = Split-Path $Project -Leaf }
if (-not $Branch) {
  try { $Branch = (git -C $Project symbolic-ref --short HEAD 2>$null) } catch { $Branch = "" }
  if ($LASTEXITCODE -ne 0 -or -not $Branch) { $Branch = "main" }
}
$today = Get-Date -Format "yyyy-MM-dd"
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Get-Rendered([string]$template, [string]$partName = "") {
  $text = [IO.File]::ReadAllText((Join-Path $templates $template))
  $text.Replace("{{PROJECT}}", $Name).Replace("{{BRANCH}}", $Branch).Replace("{{DATE}}", $today).Replace("{{PART}}", $partName)
}

$made = @(); $kept = @()
function Add-Note([string]$template, [string]$dest, [string]$partName = "") {
  $path = Join-Path $Project $dest
  if (Test-Path $path) { $script:kept += $dest; return }
  New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
  [IO.File]::WriteAllText($path, (Get-Rendered $template $partName), $utf8)
  $script:made += $dest
}

$claude = Join-Path $Project "CLAUDE.md"
if (-not (Test-Path $claude)) {
  [IO.File]::WriteAllText($claude, (Get-Rendered "CLAUDE.md"), $utf8); $made += "CLAUDE.md"
} elseif ((Get-Content $claude -Raw) -match "continuity-notes: start") {
  $kept += "CLAUDE.md"
} else {
  [IO.File]::AppendAllText($claude, "`n" + (Get-Rendered "CLAUDE.md"), $utf8)
  $made += "CLAUDE.md (rules block appended)"
}

Add-Note "START-HERE.md" "START-HERE.md"
Add-Note "DECISIONS.md" "DECISIONS.md"
Add-Note "RUN-LOG.md" "RUN-LOG.md"
if ($Server) { Add-Note "SERVER-CHANGES.md" "SERVER-CHANGES.md" }
foreach ($p in ($Part -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })) { Add-Note "AGENTS.md" (Join-Path $p "AGENTS.md") $p }

Write-Output "Project: $Project (branch $Branch)"
$made | ForEach-Object { Write-Output "  made: $_" }
$kept | ForEach-Object { Write-Output "  kept (already there): $_" }
Write-Output 'Next: fill the TODO lines in START-HERE.md and each AGENTS.md, then commit "Add continuity notes".'
exit 0
