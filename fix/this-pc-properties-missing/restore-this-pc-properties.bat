@echo off
setlocal
title Fix: This PC Properties
rem ------------------------------------------------------------------
rem  Fixes "Properties" missing from the right-click menu of
rem  This PC.
rem  The policy NoPropertiesMyComputer removes that entry.
rem  This script:
rem    1. notes the old value in this-pc-properties-backup.txt next to
rem       this file
rem    2. removes the value NoPropertiesMyComputer for your user
rem       account
rem  Sign out and in again (or restart) for it to take effect.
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
for /f "tokens=3" %%A in ('reg query "%KEY%" /v NoPropertiesMyComputer 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy NoPropertiesMyComputer (removes Properties on This PC):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0this-pc-properties-backup.txt" (>"%~dp0this-pc-properties-backup.txt" echo %OLD%)
reg delete "%KEY%" /v NoPropertiesMyComputer /f >nul 2>&1
reg query "%KEY%" /v NoPropertiesMyComputer >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
