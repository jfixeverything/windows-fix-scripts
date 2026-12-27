@echo off
setlocal
title Undo: Stuck in Safe Mode
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the safe-boot switch again, as it was before the fix.
rem  It reads the note the fix saved next to itself:
rem  safe-boot-backup.txt.
rem  If that file is not there, it changes nothing.
rem  After this, Windows starts in Safe Mode again.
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
set "BAK=%~dp0safe-boot-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
echo.
echo  This script will set the safe-boot switch again: %OLD%
echo  Windows will start in Safe Mode on the next boot.
echo.
if "%AUTO%"=="0" pause
bcdedit /set {current} safeboot %OLD% >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the safe-boot switch is set again, as before the fix.
if not "%RC%"=="0" echo  FAIL: the switch could not be set.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the switch was not set when the fix ran, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
