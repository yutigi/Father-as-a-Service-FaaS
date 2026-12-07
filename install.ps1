# พ่อมึง — Father-as-a-Service (FaaS) installer (Windows / PowerShell)
# Usage: .\install.ps1 [claude|codex|all] [-Project] [-Force]
#   claude  -> ~\.claude\skills\por-mueng       (or .claude\skills with -Project)
#   codex   -> ~\.agents\skills\por-mueng       (or .agents\skills with -Project)
#   all     -> both (default when no target given)

[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [ValidateSet('claude', 'codex', 'all')]
    [string]$Target = 'all',
    [switch]$Project,
    [Alias('f')]
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$SkillName = 'por-mueng'
$Src = Join-Path $PSScriptRoot 'SKILL.md'

if (-not (Test-Path -LiteralPath $Src -PathType Leaf)) {
    Write-Error "SKILL.md not found next to install.ps1 ($Src)"
    exit 1
}

function Install-To([string]$Base) {
    $dest = Join-Path $Base $SkillName
    $destFile = Join-Path $dest 'SKILL.md'
    if ((Test-Path -LiteralPath $destFile) -and -not $Force) {
        $reply = Read-Host "overwrite $destFile? [y/N]"
        if ($reply -notmatch '^(y|yes)$') {
            Write-Host "skipped $dest"
            return
        }
    }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -LiteralPath $Src -Destination $destFile -Force
    Write-Host "installed -> $destFile"
}

if ($Project) {
    $ClaudeBase = '.claude\skills'
    $CodexBase = '.agents\skills'
} else {
    $ClaudeBase = Join-Path $HOME '.claude\skills'
    $CodexBase = Join-Path $HOME '.agents\skills'
}

switch ($Target) {
    'claude' { Install-To $ClaudeBase }
    'codex'  { Install-To $CodexBase }
    'all'    { Install-To $ClaudeBase; Install-To $CodexBase }
}

Write-Host ''
Write-Host 'เสร็จแล้วลูก เปิด agent ใหม่แล้วเรียก /por-mueng หรือ /พ่อมึง ได้เลย'
