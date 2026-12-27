@echo off
setlocal
title Undo: Fast Startup
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts Fast Startup back as it was before the fix. It reads
rem  the note the fix saved next to itself:
rem  fast-startup-backup.txt.
rem  If that file is not there, it changes nothing.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power"
set "BAK=%~dp0fast-startup-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
echo.
echo  This script will put Fast Startup back as it was before the fix.
echo.
if "%AUTO%"=="0" pause
reg add "%KEY%" /v HiberbootEnabled /t REG_DWORD /d %OLD% /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: Fast Startup is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
