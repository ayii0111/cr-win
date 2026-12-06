# cr-win

`cr` for Windows PowerShell：Claude Code session 管理器。

對應 macOS 上的 `sm`（[cc-session-manager](https://github.com/ayii0111/cc-session-manager)），在 Windows 改名為 `cr`。安裝時會下載它最新 release 的 `sm.js`。

## 需求

- Windows 10 x64 以上，Windows PowerShell 5.1 或 PowerShell 7
- [Claude Code](https://docs.claude.com/en/docs/claude-code)
- Node.js 18 以上（`winget install OpenJS.NodeJS.LTS`）

## 安裝

一鍵安裝：

```powershell
irm https://raw.githubusercontent.com/ayii0111/cr-win/main/install.ps1 | iex
```

或先下載、檢視內容後再執行：

```powershell
irm https://raw.githubusercontent.com/ayii0111/cr-win/main/install.ps1 -OutFile install.ps1
# 使用者自行檢視內容
.\install.ps1
```

> 若 `.\install.ps1` 出現「已停用指令碼執行」，改用 `powershell -ExecutionPolicy Bypass -File .\install.ps1`。

安裝完成後，目前視窗可以直接使用 `cr`；其他已開啟的視窗要重開才會生效。重新執行安裝指令即可更新到最新版。

## 使用

```powershell
cr
```

以樹狀清單瀏覽所有專案的 claude session，可接續、新開、改名、刪除。
選了專案或 session 後，離開時目前的 PowerShell 會自動切換到該專案目錄。

功能說明見 [cc-session-manager](https://github.com/ayii0111/cc-session-manager)。

## 移除

```powershell
irm https://raw.githubusercontent.com/ayii0111/cr-win/main/uninstall.ps1 | iex
```

## 安裝了什麼

- 檔案放在 `%LOCALAPPDATA%\cc-win-tools\`，指令在共用的 `bin\` 資料夾（cl / cc / cr / cw / cs 共用）
- 把 `bin\` 加進使用者 PATH，**不會**修改 PowerShell 設定檔（`$PROFILE`）
- 若執行原則（execution policy）不允許執行本機 `.ps1`，會把 CurrentUser 範圍設為 `RemoteSigned`
- 移除時只刪除本工具的檔案；`bin\` 清空後才會從 PATH 移除。執行原則不會改回

## 指令名稱衝突

Windows 的 PATH 一律是「系統 PATH 在前、使用者 PATH 在後」。若系統 PATH 中已有同名程式（例如 MinGW 的 `cc.exe`），會優先執行那個程式，安裝時會顯示警告。遇到這種情況，可用完整路徑執行 `& "$env:LOCALAPPDATA\cc-win-tools\bin\cr.ps1"`，或把衝突程式所在的資料夾從系統 PATH 移除。
