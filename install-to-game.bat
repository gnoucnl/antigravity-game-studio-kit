@echo off
setlocal
REM Keo-tha thu muc du an game vao file nay, hoac nhap dup de nhap duong dan.
if "%~1"=="" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-to-game.ps1"
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-to-game.ps1" -Target "%~1"
)
echo.
pause
