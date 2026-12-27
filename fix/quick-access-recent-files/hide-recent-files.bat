@echo off
setlocal
title Fix: Recent files
rem ------------------------------------------------------------------
rem  Stops File Explorer listing your recently used files and
rem  frequently used folders in Quick access.
rem  This script:
rem    1. notes the two old values in recent-files-backup.txt
rem       next to this file
rem    2. sets ShowRecent = 0 and ShowFrequent = 0 for your user
rem       account
rem  Folders you pinned to Quick access yourself stay. Open a
rem  new File Explorer window to see the change.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer"
set "O1=ABSENT"
set "O2=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ShowRecent 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ShowFrequent 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
echo.
echo  Recent files and frequent folders in Quick access:
if "%O1%%O2%"=="0x00x0" (echo    Hidden) else (echo    Shown)
echo.
echo  This script will hide them. Folders you pinned yourself stay.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0recent-files-backup.txt" (>"%~dp0recent-files-backup.txt" echo %O1% %O2%)
reg add "%KEY%" /v ShowRecent /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg add "%KEY%" /v ShowFrequent /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Quick access no longer lists recent files and frequent folders.
if not "%RC%"=="0" echo  FAIL: a setting could not be changed.
echo  Open a new File Explorer window to see it.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
