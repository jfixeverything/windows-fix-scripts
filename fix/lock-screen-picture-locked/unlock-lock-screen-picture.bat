@echo off
setlocal
title Fix: Lock screen picture
rem ------------------------------------------------------------------
rem  Fixes the lock screen background being greyed out in
rem  Settings.
rem  The policy NoChangingLockScreen locks the picture.
rem  This script:
rem    1. notes the old value in lock-screen-backup.txt next to
rem       this file
rem    2. removes the value NoChangingLockScreen, for the whole
rem       PC
rem  Sign out and in again (or restart) for it to take effect.
rem  On a company or school PC, ask the administrator instead.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v NoChangingLockScreen 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy NoChangingLockScreen (locks the lock screen picture):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0lock-screen-backup.txt" (>"%~dp0lock-screen-backup.txt" echo %OLD%)
reg delete "%KEY%" /v NoChangingLockScreen /f >nul 2>&1
reg query "%KEY%" /v NoChangingLockScreen >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
