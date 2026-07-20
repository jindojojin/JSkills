[CmdletBinding()]
param(
  [ValidateSet('codex', 'claude', 'opencode', 'all')]
  [string]$Tool,
  [string]$Skills,
  [switch]$Force,
  [switch]$List
)

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsRoot = Join-Path $RepoRoot 'skills'
$AvailableSkills = @(Get-ChildItem -LiteralPath $SkillsRoot -Directory | Sort-Object Name)
if ($AvailableSkills.Count -eq 0) { throw 'No skills found.' }

Write-Host 'Available skills:'
for ($Index = 0; $Index -lt $AvailableSkills.Count; $Index++) {
  $Skill = $AvailableSkills[$Index]
  $Description = (Select-String -LiteralPath (Join-Path $Skill.FullName 'SKILL.md') -Pattern '^description:' | Select-Object -First 1).Line -replace '^description:\s*', ''
  Write-Host ('  {0}) {1} — {2}' -f ($Index + 1), $Skill.Name, $Description)
}
if ($List) { exit 0 }

if (-not $Skills) { $Skills = Read-Host 'Choose skill numbers (comma-separated, or all)' }
if (-not $Tool) { $Tool = Read-Host 'Target tool (codex, claude, opencode, or all)' }
if ($Tool -notin @('codex', 'claude', 'opencode', 'all')) { throw 'Invalid tool.' }

if ($Skills -eq 'all') {
  $SelectedSkills = $AvailableSkills
} else {
  $SelectedSkills = foreach ($NumberText in ($Skills -split ',')) {
    $Number = 0
    if (-not [int]::TryParse($NumberText.Trim(), [ref]$Number) -or $Number -lt 1 -or $Number -gt $AvailableSkills.Count) {
      throw "Invalid skill selection: $NumberText"
    }
    $AvailableSkills[$Number - 1]
  }
}

$ConfigHome = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { $env:APPDATA }
function Install-SkillSet([string]$DestinationRoot) {
  New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null
  foreach ($Skill in $SelectedSkills) {
    $Destination = Join-Path $DestinationRoot $Skill.Name
    if (Test-Path -LiteralPath $Destination) {
      if (-not $Force) {
        Write-Warning "Exists: $Destination (rerun with -Force to replace safely)"
        continue
      }
      $Backup = "$Destination.backup.$(Get-Date -Format 'yyyyMMddHHmmss')"
      Move-Item -LiteralPath $Destination -Destination $Backup
      Write-Host "Backed up $Destination to $Backup"
    }
    Copy-Item -LiteralPath $Skill.FullName -Destination $Destination -Recurse
    Write-Host "Installed $($Skill.Name) -> $Destination"
  }
}

$Targets = @{
  codex = if ($env:CODEX_SKILLS_DIR) { $env:CODEX_SKILLS_DIR } else { Join-Path $env:USERPROFILE '.agents\skills' }
  claude = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $env:USERPROFILE '.claude\skills' }
  opencode = if ($env:OPENCODE_SKILLS_DIR) { $env:OPENCODE_SKILLS_DIR } else { Join-Path $ConfigHome 'opencode\skill' }
}
if ($Tool -eq 'all') { $Targets.Values | ForEach-Object { Install-SkillSet $_ } } else { Install-SkillSet $Targets[$Tool] }
