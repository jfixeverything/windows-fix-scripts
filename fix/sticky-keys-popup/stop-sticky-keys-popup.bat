@echo off
setlocal
title Fix: Sticky Keys popup
rem ------------------------------------------------------------------
rem  Stops the popup "Do you want to turn on Sticky Keys?" that
rem  appears when Shift is pressed five times.
rem  This script:
rem    1. notes the old value in sticky-keys-backup.txt next to
rem       this file
rem    2. sets the StickyKeys value Flags = 506 for your user
rem       account, which switches the Shift shortcut off
rem  Sign out and in again (or restart) for it to take effect.
rem  Run it while signed in as the user who gets the popup.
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
set "KEY=HKCU\Control Panel\Accessibility\StickyKeys"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v Flags 2^>nul ^| find "REG_SZ"') do set "OLD=%%A"
echo.
echo  Sticky Keys shortcut (Shift five times):
if "%OLD%"=="506" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0sticky-keys-backup.txt" (>"%~dp0sticky-keys-backup.txt" echo %OLD%)
reg add "%KEY%" /v Flags /t REG_SZ /d 506 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the Sticky Keys shortcut is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
