# Oh My Posh — Tokyo Custom Theme with Python Virtual Environment Indicator

A customization of the **Tokyo** theme for [Oh My Posh](https://ohmyposh.dev/) on Windows PowerShell / PowerShell 7+ (`pwsh`), adding a dedicated line segment to detect and display the active Python Virtual Environment (`venv`, `.venv`, `conda`) while preserving the original Tokyo theme structure and color palette.

---

## 📸 Preview Prompt

### Without an active virtual environment:
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ ~\Workspace\temp-cad]
└─> 
```

### With `.venv` activated:
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ Python: .venv]
┣[ ~\Workspace\temp-cad]
└─> 
```

### With a custom-named virtual environment activated (e.g., `machine-learning`):
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ Python: machine-learning]
┣[ ~\Workspace\temp-cad]
└─> 
```

---

## ✨ Highlights & Improvements

1. **Dedicated Python venv Line (`display_mode: environment`):**
   - Appears only when a virtual environment is actually activated (`VIRTUAL_ENV`, `CONDA_DEFAULT_ENV`).
   - Automatically hides on `deactivate` without leaving an empty line or an orphaned `┣` character.
   - Directories containing a `.venv` folder that have not run `Activate.ps1` will **not** display the indicator (prevents false positives).
   - Sets `folder_name_fallback: false` to keep the exact `.venv` or custom environment name instead of falling back to the parent folder name.
   - Sets `home_enabled: true` so the indicator does not disappear when navigating to `$HOME` (`~`).

2. **Optimized & Reliable PowerShell Profile:**
   - **Completely removes `Get-AppxPackage`**: The old command spawned a background PowerShell 5.1 child process to locate the Store installation path, slowing terminal startup by 1–2 seconds.
   - **Removes `theme-path.txt` cache**: Points directly to the standard path `$env:LOCALAPPDATA\oh-my-posh\tokyo-custom.omp.json`, independent of Oh My Posh updates.
   - **Cross-edition compatibility**: Works seamlessly on both PowerShell Core 7+ (`pwsh`) and Windows PowerShell 5.1 (`powershell.exe`).
   - **Works on light and dark backgrounds**: Icons and plain PSReadLine text use the terminal's default foreground (dark on One Half Light, light on a dark elevated console) instead of hardcoded black.

---

## 🛠️ Prerequisites

- **PowerShell**: PowerShell 7+ (`pwsh`) or Windows PowerShell 5.1.
- **Oh My Posh**: Version 31+ (recommended installation via `winget` or `scoop`):
  ```powershell
  winget install JanDeDobbeleer.OhMyPosh -s winget
  ```
- **Nerd Font**: A font with full glyph support such as **JetBrainsMono Nerd Font**, **MesloLGS NF**, or **CaskaydiaCove NF**.
  - Download from: [Nerd Fonts Releases](https://www.nerdfonts.com/font-downloads)
  - Configure in Windows Terminal: `Settings -> Profiles -> Defaults -> Appearance -> Font face: JetBrainsMono Nerd Font`.
- **PowerShell Modules (optional, recommended)**:
  ```powershell
  Install-Module -Name Terminal-Icons -Scope CurrentUser -Force
  Install-Module -Name PSReadLine -Scope CurrentUser -Force
  ```

---

## 🚀 Installation

### Option 1: Automatic via `install.ps1`

1. Clone the repository:
   ```powershell
   git clone https://github.com/yinlin49/oh-my-posh-tokyo-custom.git $env:USERPROFILE\Workspace\oh-my-posh-tokyo-custom
   cd $env:USERPROFILE\Workspace\oh-my-posh-tokyo-custom
   ```
2. Run the install script:
   ```powershell
   .\install.ps1
   ```
   The script will automatically:
   - Copy `tokyo-custom.omp.json` to `%LOCALAPPDATA%\oh-my-posh\`.
   - Back up your existing `$PROFILE` file with a timestamp.
   - Install the optimized `Microsoft.PowerShell_profile.ps1`.
   - Link the profile for Windows PowerShell 5.1 as well.

3. Reload the configuration:
   ```powershell
   . $PROFILE
   ```

---

### Option 2: Manual Installation

1. Copy the theme file:
   ```powershell
   $dest = Join-Path $env:LOCALAPPDATA 'oh-my-posh'
   New-Item -ItemType Directory -Force -Path $dest | Out-Null
   Copy-Item .\tokyo-custom.omp.json "$dest\tokyo-custom.omp.json" -Force
   ```

2. Update `$PROFILE`:
   Open your profile file in an editor:
   ```powershell
   notepad $PROFILE
   ```
   Paste the contents of `Microsoft.PowerShell_profile.ps1` and save.

---

## 🔄 Updating the Theme

If you edit `tokyo-custom.omp.json` in this repository, run:
```powershell
.\update-theme.ps1
```
to immediately sync it to your local directory without restarting your machine.

---

## 🧪 Test Results

| Test Case | Actual Result | Status |
|---|---|---|
| PowerShell 7+ terminal startup | Loaded successfully, 0 errors, instant startup | PASS |
| Windows PowerShell 5.1 startup | Loaded successfully, no ANSI/color syntax errors | PASS |
| No venv activated | Python line completely hidden, no blank line | PASS |
| `.venv` activated (`.\.venv\Scripts\Activate.ps1`) | Displays `┣[ Python: .venv]` | PASS |
| Custom-named environment activated | Displays the exact environment name | PASS |
| Running `deactivate` | Python line disappears immediately | PASS |
| Changing directory (`cd ~`, `cd ..`) while venv active | Python line remains visible continuously | PASS |
| Directory has `.venv` folder but not activated | Indicator not displayed | PASS |
| Inside a Git repository | Displays Project, Python, Git, and Path together | PASS |
| Previous command failed (exit code != 0) | Status segment changes color to indicate error accurately | PASS |

---

## 📄 License

MIT License. Based on the original Tokyo theme by [Jan De Dobbeleer (Oh My Posh)](https://github.com/JanDeDobbeleer/oh-my-posh).
