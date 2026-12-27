@echo off
setlocal
title Fix: Microphone access
rem ------------------------------------------------------------------
rem  Fixes "Allow apps to access your microphone" being greyed
rem  out, so that no app can use the microphone.
rem  The policy LetAppsAccessMicrophone = 2 denies it to all apps.
rem  This script:
rem    1. notes the old value in microphone-access-backup.txt next to
rem       this file
rem    2. removes the value LetAppsAccessMicrophone, for the whole
rem       PC
rem  Restart for it to take effect.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v LetAppsAccessMicrophone 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy LetAppsAccessMicrophone (denies the microphone to apps):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0microphone-access-backup.txt" (>"%~dp0microphone-access-backup.txt" echo %OLD%)
reg delete "%KEY%" /v LetAppsAccessMicrophone /f >nul 2>&1
reg query "%KEY%" /v LetAppsAccessMicrophone >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Restart the PC.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
