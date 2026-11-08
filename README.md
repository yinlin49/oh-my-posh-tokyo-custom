# Oh My Posh — Tokyo Custom Theme with Python Virtual Environment Indicator

Customization của theme **Tokyo** dành cho [Oh My Posh](https://ohmyposh.dev/) trên Windows PowerShell / PowerShell 7+ (`pwsh`), bổ sung segment nhận diện và hiển thị Python Virtual Environment (`venv`, `.venv`, `conda`) theo một dòng riêng biệt, giữ nguyên cấu trúc và màu sắc đặc trưng của theme Tokyo.

---

## 📸 Preview Prompt

### Khi chưa kích hoạt virtual environment:
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ ~\Workspace\temp-cad]
└─> 
```

### Khi kích hoạt `.venv`:
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ Python: .venv]
┣[ ~\Workspace\temp-cad]
└─> 
```

### Khi kích hoạt virtual environment tên khác (ví dụ `machine-learning`):
```text
┏[ 11/08/2026 @ 9:34:20 AM +07][ dinhq ::  yinlin][ RAM: 24/47GB][ 100][ 0s]
┣[ Python: machine-learning]
┣[ ~\Workspace\temp-cad]
└─> 
```

---

## ✨ Điểm nổi bật & Cải tiến

1. **Dedicated Python venv Line (`display_mode: environment`):**
   - Chỉ xuất hiện khi có environment thực sự được kích hoạt (`VIRTUAL_ENV`, `CONDA_DEFAULT_ENV`).
   - Tự động ẩn đi khi `deactivate` mà không để lại dòng trống hay ký tự `┣` mồ côi.
   - Thư mục có chứa folder `.venv` nhưng chưa chạy `Activate.ps1` sẽ **không** hiển thị (tránh báo ảo).
   - Thiết lập `folder_name_fallback: false` để giữ đúng tên `.venv` hoặc tên tùy chỉnh thay vì bị đổi thành tên thư mục cha.
   - Thiết lập `home_enabled: true` để indicator không bị biến mất khi di chuyển về thư mục `$HOME` (`~`).

2. **PowerShell Profile tối ưu & ổn định:**
   - **Loại bỏ hoàn toàn lệnh `Get-AppxPackage`**: Lệnh cũ khởi chạy một tiến trình PowerShell 5.1 con ngầm để dò đường dẫn cài đặt Store làm chậm thời gian mở terminal từ 1-2 giây.
   - **Loại bỏ cache `theme-path.txt`**: Cấu hình theme trực tiếp qua đường dẫn chuẩn `$env:LOCALAPPDATA\oh-my-posh\tokyo-custom.omp.json`, độc lập với các bản update Oh My Posh.
   - **Cross-edition compatibility**: Tương thích mượt mà cho cả PowerShell Core 7+ (`pwsh`) và Windows PowerShell 5.1 (`powershell.exe`).
   - **Bảo toàn giao diện sáng (Light Terminal)**: Lưu giữ cấu hình màu PSReadLine và `Terminal-Icons` cho nền sáng (One Half Light).

---

## 🛠️ Yêu cầu môi trường

- **PowerShell**: PowerShell 7+ (`pwsh`) hoặc Windows PowerShell 5.1.
- **Oh My Posh**: Phiên bản 31+ (khuyến nghị cài qua `winget` hoặc `scoop`):
  ```powershell
  winget install JanDeDobbeleer.OhMyPosh -s winget
  ```
- **Nerd Font**: Font có hỗ trợ glyphs đầy đủ như **JetBrainsMono Nerd Font**, **MesloLGS NF**, hoặc **CaskaydiaCove NF**.
  - Tải tại: [Nerd Fonts Releases](https://www.nerdfonts.com/font-downloads)
  - Cấu hình trong Windows Terminal: `Settings -> Profiles -> Defaults -> Appearance -> Font face: JetBrainsMono Nerd Font`.
- **PowerShell Modules (tùy chọn nhưng khuyến nghị)**:
  ```powershell
  Install-Module -Name Terminal-Icons -Scope CurrentUser -Force
  Install-Module -Name PSReadLine -Scope CurrentUser -Force
  ```

---

## 🚀 Hướng dẫn cài đặt

### Cách 1: Tự động bằng script `install.ps1`

1. Clone repository về máy:
   ```powershell
   git clone https://github.com/yinlin49/oh-my-posh-tokyo-custom.git $env:USERPROFILE\Workspace\oh-my-posh-tokyo-custom
   cd $env:USERPROFILE\Workspace\oh-my-posh-tokyo-custom
   ```
2. Chạy script cài đặt:
   ```powershell
   .\install.ps1
   ```
   Script sẽ tự động:
   - Copy `tokyo-custom.omp.json` vào `%LOCALAPPDATA%\oh-my-posh\`.
   - Backup file `$PROFILE` hiện tại với timestamp.
   - Cài đặt `Microsoft.PowerShell_profile.ps1` đã được tối ưu.
   - Liên kết cho cả Windows PowerShell 5.1.

3. Tải lại cấu hình:
   ```powershell
   . $PROFILE
   ```

---

### Cách 2: Cài đặt thủ công

1. Copy file theme:
   ```powershell
   $dest = Join-Path $env:LOCALAPPDATA 'oh-my-posh'
   New-Item -ItemType Directory -Force -Path $dest | Out-Null
   Copy-Item .\tokyo-custom.omp.json "$dest\tokyo-custom.omp.json" -Force
   ```

2. Cập nhật `$PROFILE`:
   Mở file profile bằng editor:
   ```powershell
   notepad $PROFILE
   ```
   Dán nội dung từ file `Microsoft.PowerShell_profile.ps1` vào và lưu lại.

---

## 🔄 Cập nhật Theme

Nếu bạn chỉnh sửa file `tokyo-custom.omp.json` trong repository này, chạy:
```powershell
.\update-theme.ps1
```
để đồng bộ ngay vào thư mục local mà không cần khởi động lại máy.

---

## 🧪 Kết quả kiểm thử

| Trường hợp kiểm thử | Kết quả thực tế | Trạng thái |
|---|---|---|
| Khởi động terminal PowerShell 7+ | Load thành công, 0 lỗi, startup tức thì | PASS |
| Khởi động Windows PowerShell 5.1 | Load thành công, không lỗi cú pháp ANSI/color | PASS |
| Khi chưa kích hoạt venv | Ẩn hoàn toàn dòng Python, không có dòng trống | PASS |
| Kích hoạt `.venv` (`.\.venv\Scripts\Activate.ps1`) | Hiển thị `┣[ Python: .venv]` | PASS |
| Kích hoạt environment tên tùy chỉnh | Hiển thị đúng tên environment | PASS |
| Chạy `deactivate` | Dòng Python biến mất ngay lập tức | PASS |
| Chuyển thư mục (`cd ~`, `cd ..`) khi venv vẫn active | Dòng Python vẫn hiển thị liên tục | PASS |
| Thư mục có folder `.venv` nhưng chưa activate | Không hiển thị indicator | PASS |
| Hoạt động trong Git repository | Hiển thị song song Project, Python, Git và Path | PASS |
| Lệnh trước đó bị lỗi (exit code != 0) | Segment Status đổi màu hiển thị lỗi chính xác | PASS |

---

## 📄 License

MIT License. Dựa trên theme Tokyo gốc của tác giả [Jan De Dobbeleer (Oh My Posh)](https://github.com/JanDeDobbeleer/oh-my-posh).
