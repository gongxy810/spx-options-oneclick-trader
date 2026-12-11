@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
if exist "瞬衡 SPX Trader.exe" (
  start "" "瞬衡 SPX Trader.exe" --live
  exit /b 0
)
echo Application files are missing. Restore the complete release folder.
pause