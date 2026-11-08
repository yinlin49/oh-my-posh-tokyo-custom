<#
.SYNOPSIS
    Installs tokyo-custom.omp.json and configures PowerShell profile.
#>

[CmdletBinding()]
param(
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

Write-Host "==> Installing Oh My Posh Tokyo Custom Theme..." -ForegroundColor Cyan

# 1. Target theme directory: $env:LOCALAPPDATA\oh-my-posh
$targetThemeDir = Join-Path $env:LOCALAPPDATA 'oh-my-posh'
if (-not (Test-Path $targetThemeDir)) {
    New-Item -ItemType Directory -Force -Path $targetThemeDir | Out-Null
}

$sourceTheme = Join-Path $PSScriptRoot 'tokyo-custom.omp.json'
$targetTheme = Join-Path $targetThemeDir 'tokyo-custom.omp.json'

Copy-Item -Path $sourceTheme -Destination $targetTheme -Force
Write-Host "    [OK] Copied theme to $targetTheme" -ForegroundColor Green

# 2. Configure PowerShell Profile
$profilePath = $PROFILE
$profileDir = Split-Path $profilePath

if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Force -Path $profileDir | Out-Null
}

$sourceProfile = Join-Path $PSScriptRoot 'Microsoft.PowerShell_profile.ps1'

if (Test-Path $profilePath) {
    $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $backupPath = "$profilePath.bak.$timestamp"
    Copy-Item -Path $profilePath -Destination $backupPath -Force
    Write-Host "    [OK] Backed up current profile to $backupPath" -ForegroundColor Yellow
}

Copy-Item -Path $sourceProfile -Destination $profilePath -Force
Write-Host "    [OK] Installed profile to $profilePath" -ForegroundColor Green

# 3. If Windows PowerShell 5.1 exists, link or copy profile
$winProfilePath = [System.IO.Path]::Combine([Environment]::GetFolderPath('MyDocuments'), 'WindowsPowerShell', 'Microsoft.PowerShell_profile.ps1')
$winProfileDir = Split-Path $winProfilePath
if (-not (Test-Path $winProfileDir)) {
    New-Item -ItemType Directory -Force -Path $winProfileDir | Out-Null
}
if (-not (Test-Path $winProfilePath) -or $Force) {
    Set-Content -Path $winProfilePath -Value ". '$profilePath'" -Force
    Write-Host "    [OK] Linked Windows PowerShell profile to $profilePath" -ForegroundColor Green
}

Write-Host "`n==> Installation Complete!" -ForegroundColor Cyan
Write-Host "Restart your terminal or run: . `$PROFILE" -ForegroundColor Gray
