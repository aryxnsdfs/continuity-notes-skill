<#
Install this skill for Claude Code.

  .\install.ps1                    # for you, in every project: ~\.claude\skills\continuity-notes
  .\install.ps1 -Project <folder>  # for one project: <folder>\.claude\skills\continuity-notes

Copies SKILL.md, templates\ and scripts\. Run it again to update.
#>
param([string]$Project = "")
$ErrorActionPreference = "Stop"

$src = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
if ($Project) {
  if (-not (Test-Path $Project -PathType Container)) { throw "Not a folder: $Project" }
  $dest = Join-Path (Resolve-Path $Project).Path ".claude\skills\continuity-notes"
} else {
  $dest = Join-Path $HOME ".claude\skills\continuity-notes"
}

New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item (Join-Path $src "SKILL.md") $dest -Force
foreach ($d in "templates", "scripts") {
  $target = Join-Path $dest $d
  if (Test-Path $target) { Remove-Item $target -Recurse -Force -Confirm:$false }
  Copy-Item (Join-Path $src $d) $target -Recurse
}
Write-Output "Installed to $dest"
Write-Output "Start a new Claude Code session; the skill is named continuity-notes."
