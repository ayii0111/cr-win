<#
.SYNOPSIS
  cr：Claude Code session 管理器（macOS 上的 sm）

.DESCRIPTION
  瀏覽所有專案的 claude session，可接續、新開、改名、刪除。
  在 session 管理器中選擇專案後，離開時會自動切換到該專案目錄。
#>

$smJs = Join-Path $PSScriptRoot '..\cr\sm.js'
if (-not (Test-Path -LiteralPath $smJs)) {
    Write-Host "Error: 找不到 $smJs，請重新安裝 cr" -ForegroundColor Red
    exit 1
}
if (-not (Get-Command node -CommandType Application -ErrorAction SilentlyContinue)) {
    Write-Host 'Error: 找不到 node，請先安裝 Node.js 18 以上版本（winget install OpenJS.NodeJS.LTS）' -ForegroundColor Red
    exit 1
}

# sm 離開前把要切換的目錄寫進這個檔案，由本腳本負責切換
# （PowerShell 腳本中的 Set-Location 會保留到呼叫端的 session）
$cwdFile = Join-Path ([IO.Path]::GetTempPath()) 'sm-cwd'
Remove-Item -LiteralPath $cwdFile -Force -ErrorAction SilentlyContinue
$env:SM_CWD_FILE = $cwdFile
try {
    & node $smJs @args
    $code = $LASTEXITCODE
} finally {
    Remove-Item Env:\SM_CWD_FILE -ErrorAction SilentlyContinue
    $target = Get-Content -LiteralPath $cwdFile -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $cwdFile -Force -ErrorAction SilentlyContinue
    if ($target) {
        $target = $target.Trim()
        if (Test-Path -LiteralPath $target -PathType Container) { Set-Location -LiteralPath $target }
    }
}
exit $code
