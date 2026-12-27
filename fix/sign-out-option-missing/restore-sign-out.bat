@echo off
setlocal
title Fix: Sign out
rem ------------------------------------------------------------------
rem  Fixes "Sign out" missing from the Ctrl+Alt+Del screen.
rem  The policy NoLogoff removes that option.
rem  This script:
rem    1. notes the old value in sign-out-backup.txt next to
rem       this file
rem    2. removes the value NoLogoff for your user
rem       account
rem  Restart for it to take effect.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v NoLogoff 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy NoLogoff (removes Sign out):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0sign-out-backup.txt" (>"%~dp0sign-out-backup.txt" echo %OLD%)
reg delete "%KEY%" /v NoLogoff /f >nul 2>&1
reg query "%KEY%" /v NoLogoff >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Restart the PC.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
