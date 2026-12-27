@echo off
setlocal
title Fix: Thumbnails
rem ------------------------------------------------------------------
rem  Brings back the picture thumbnails in File Explorer when
rem  every photo only shows a generic icon.
rem  This script:
rem    1. notes the old value in thumbnails-backup.txt next to
rem       this file
rem    2. sets IconsOnly = 0 for your user account, which
rem       switches "Always show icons, never thumbnails" off
rem  Open a new File Explorer window to see the previews.
rem  Run it while signed in as the user who has the problem.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v IconsOnly 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  "Always show icons, never thumbnails":
if "%OLD%"=="0x1" (echo    Switched on: no thumbnails) else (echo    Switched off: thumbnails are shown)
echo.
echo  This script will switch it off, so that thumbnails are shown.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0thumbnails-backup.txt" (>"%~dp0thumbnails-backup.txt" echo %OLD%)
reg add "%KEY%" /v IconsOnly /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: thumbnails are switched on.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Open a new File Explorer window to see them.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
