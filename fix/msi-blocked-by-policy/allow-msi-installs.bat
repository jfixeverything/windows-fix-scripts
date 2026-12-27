@echo off
setlocal
title Fix: Policies prevent install
rem ------------------------------------------------------------------
rem  Fixes "The system administrator has set policies to
rem  prevent this installation" when you start a setup file.
rem  The policy DisableMSI switches Windows Installer off.
rem  This script:
rem    1. notes the old value in msi-policy-backup.txt next to
rem       this file
rem    2. removes the value DisableMSI
rem  On a PC that belongs to a company or school, the policy
rem  may be set on purpose and will come back: ask the
rem  administrator there instead.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DisableMSI 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy DisableMSI (blocks MSI installers):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it, so that setups run again.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0msi-policy-backup.txt" (>"%~dp0msi-policy-backup.txt" echo %OLD%)
reg delete "%KEY%" /v DisableMSI /f >nul 2>&1
reg query "%KEY%" /v DisableMSI >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone. Start your setup file again.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
