param(
  [Parameter(Mandatory=$true)]
  [ValidateSet('claude','codex','cursor','gemini','copilot','opencode','antigravity','agents')]
  [string]$Target,
  [switch]$Global
)
$ErrorActionPreference = 'Stop'
$Source = Split-Path -Parent $PSScriptRoot
$Name = 'specforge'
$HomeDir = [Environment]::GetFolderPath('UserProfile')
$ProjectRoot = (Get-Location).Path
$map = @{
  claude = '.claude/skills'; codex = '.agents/skills'; cursor = '.cursor/skills'
  gemini = '.gemini/skills'; copilot = '.github/skills'; opencode = '.opencode/skills'
  antigravity = '.agent/skills'; agents = '.agents/skills'
}
$base = if ($Global) {
  switch ($Target) {
    'claude' { Join-Path $HomeDir '.claude/skills' }
    'codex' { Join-Path $HomeDir '.agents/skills' }
    'cursor' { Join-Path $HomeDir '.cursor/skills' }
    'gemini' { Join-Path $HomeDir '.gemini/skills' }
    'copilot' { Join-Path $HomeDir '.copilot/skills' }
    'opencode' { Join-Path $HomeDir '.config/opencode/skills' }
    'antigravity' { Join-Path $HomeDir '.gemini/antigravity/skills' }
    'agents' { Join-Path $HomeDir '.agents/skills' }
  }
} else { Join-Path $ProjectRoot $map[$Target] }
$dest = Join-Path $base $Name
New-Item -ItemType Directory -Force -Path $base | Out-Null
if (Test-Path $dest) { throw "Destination already exists: $dest. Back it up or remove it deliberately before reinstalling." }
Copy-Item -Recurse $Source $dest
Write-Host "Installed $Name to $dest"
Write-Host 'Restart/reload the CLI if needed, then list its discovered skills to verify installation.'
