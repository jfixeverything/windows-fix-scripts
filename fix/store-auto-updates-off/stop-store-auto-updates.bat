@echo off
setlocal
title Fix: Store auto updates
rem ------------------------------------------------------------------
rem  Stops the Microsoft Store updating apps automatically in
rem  the background.
rem  This script:
rem    1. notes the old value in store-updates-backup.txt next
rem       to this file
rem    2. sets the policy AutoDownload = 2 (automatic app
rem       updates off)
rem  You can still update apps by hand: Store, Library, Get
rem  updates. Windows Update itself is not affected.
rem  The policy is honoured on Pro, Enterprise and Education
rem  editions; Windows Home ignores it.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\WindowsStore"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v AutoDownload 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Automatic app updates from the Microsoft Store:
if "%OLD%"=="0x2" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off. You can still update by hand.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0store-updates-backup.txt" (>"%~dp0store-updates-backup.txt" echo %OLD%)
reg add "%KEY%" /v AutoDownload /t REG_DWORD /d 2 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the Store no longer updates apps by itself.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
