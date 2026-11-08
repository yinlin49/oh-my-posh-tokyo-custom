<#
.SYNOPSIS
    Syncs tokyo-custom.omp.json from this repo to local AppData.
#>

$sourceTheme = Join-Path $PSScriptRoot 'tokyo-custom.omp.json'
$targetTheme = Join-Path $env:LOCALAPPDATA 'oh-my-posh\tokyo-custom.omp.json'

if (Test-Path $sourceTheme) {
    Copy-Item -Path $sourceTheme -Destination $targetTheme -Force
    Write-Host "[OK] Synced $sourceTheme -> $targetTheme" -ForegroundColor Green
    Write-Host "Reload prompt by pressing Enter or restarting terminal." -ForegroundColor Gray
} else {
    Write-Error "Source theme not found: $sourceTheme"
}
