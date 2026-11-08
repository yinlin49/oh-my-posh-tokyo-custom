Import-Module -Name Terminal-Icons -ErrorAction SilentlyContinue

# Light background environment flag for CLI tools (Foreground 0 = Dark, Background 15 = Light)
$env:COLORFGBG = "0;15"

# PSReadLine colors for Light Terminal (One Half Light / White background)
if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine -ErrorAction SilentlyContinue
    $esc = [char]27
    $colors = @{
        Default   = "$esc[30m"
        Command   = "$esc[34m"
        Parameter = "$esc[35m"
        Operator  = "$esc[30m"
        Variable  = "$esc[32m"
        String    = "$esc[33m"
        Number    = "$esc[35m"
        Type      = "$esc[36m"
        Member    = "$esc[30m"
        Comment   = "$esc[90m"
        Error     = "$esc[31m"
        Selection = "$esc[37;44m"
    }

    if ($PSVersionTable.PSEdition -eq 'Core') {
        $colors['InlinePrediction'] = "$esc[38;5;244m"
        $colors['ListPredictionTooltip'] = "$esc[38;5;244;3m"
    }

    Set-PSReadLineOption -Colors $colors -ErrorAction SilentlyContinue
}

# Oh My Posh initialization
# Local custom theme (stable, offline, no slow AppX / network queries on startup)
$ompTheme = Join-Path $env:LOCALAPPDATA 'oh-my-posh\tokyo-custom.omp.json'

if (-not (Test-Path $ompTheme) -and $env:POSH_THEMES_PATH) {
    $ompTheme = Join-Path $env:POSH_THEMES_PATH 'tokyo.omp.json'
}

$shell = if ($PSVersionTable.PSEdition -eq 'Core') { 'pwsh' } else { 'powershell' }

if ($ompTheme -and (Test-Path $ompTheme)) {
    oh-my-posh init $shell --config $ompTheme | Invoke-Expression
} else {
    oh-my-posh init $shell | Invoke-Expression
}
