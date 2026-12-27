@echo off
setlocal
title Fix: Path too long
rem ------------------------------------------------------------------
rem  Lifts the 260 character path limit of Windows, which causes
rem  "Filename too long" and "Path too long" errors in Git,
rem  Python, npm and other tools.
rem  This script:
rem    1. notes the old value in long-paths-backup.txt next to
rem       this file
rem    2. sets LongPathsEnabled = 1
rem  It helps programs that are built for long paths. File
rem  Explorer itself keeps the old limit. Start the program
rem  again afterwards; a restart makes sure every program sees
rem  the change.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\FileSystem"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v LongPathsEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Long paths (more than 260 characters):
if "%OLD%"=="0x1" (echo    Switched on) else (echo    Switched off)
echo.
echo  This script will switch them on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0long-paths-backup.txt" (>"%~dp0long-paths-backup.txt" echo %OLD%)
reg add "%KEY%" /v LongPathsEnabled /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: long paths are switched on.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
