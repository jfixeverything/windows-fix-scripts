@echo off
setlocal
title Fix: Aero Shake
rem ------------------------------------------------------------------
rem  Turns off Aero Shake: shaking a window by its title bar no
rem  longer minimizes all the other windows.
rem  This script:
rem    1. notes the old value in aero-shake-backup.txt next to
rem       this file
rem    2. sets DisallowShaking = 1 for your user account
rem  Sign out and in again (or restart) for it to take effect.
rem  Run it while signed in as the user who wants this.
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
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DisallowShaking 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Aero Shake (shake a window to minimize the others):
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0aero-shake-backup.txt" (>"%~dp0aero-shake-backup.txt" echo %OLD%)
reg add "%KEY%" /v DisallowShaking /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Aero Shake is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
