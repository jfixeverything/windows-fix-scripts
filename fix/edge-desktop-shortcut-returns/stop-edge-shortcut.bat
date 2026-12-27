@echo off
setlocal
title Fix: Edge shortcut
rem ------------------------------------------------------------------
rem  Stops the Microsoft Edge updater putting an Edge shortcut
rem  back on the desktop after updates.
rem  This script:
rem    1. notes the old value in edge-shortcut-backup.txt next
rem       to this file
rem    2. sets the policy CreateDesktopShortcutDefault = 0
rem  It does not delete a shortcut that is already there: delete
rem  that one yourself, one last time. Edge itself and its
rem  updates work as before.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v CreateDesktopShortcutDefault 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Edge updater creating a desktop shortcut:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Allowed)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0edge-shortcut-backup.txt" (>"%~dp0edge-shortcut-backup.txt" echo %OLD%)
reg add "%KEY%" /v CreateDesktopShortcutDefault /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the Edge updater no longer creates a desktop shortcut.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  If a shortcut is on the desktop now, delete it one last time.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
