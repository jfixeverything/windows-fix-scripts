@echo off
setlocal
title Fix: Finish setting up
rem ------------------------------------------------------------------
rem  Stops the full-screen "Let's finish setting up your
rem  device" page that appears at sign-in after updates.
rem  This script:
rem    1. notes the old value in finish-setup-backup.txt next to
rem       this file
rem    2. sets ScoobeSystemSettingEnabled = 0 for your user
rem       account
rem  Nothing else changes. Run it while signed in as the user
rem  who gets the screen.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ScoobeSystemSettingEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  "Let's finish setting up your device" screen:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0finish-setup-backup.txt" (>"%~dp0finish-setup-backup.txt" echo %OLD%)
reg add "%KEY%" /v ScoobeSystemSettingEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the setup screen is switched off for this account.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
