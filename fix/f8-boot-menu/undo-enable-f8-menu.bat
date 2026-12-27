@echo off
setlocal
title Undo: F8 boot menu
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the boot menu policy back as it was before the fix.
rem  It reads the note the fix saved next to itself:
rem  f8-menu-backup.txt.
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
set "BAK=%~dp0f8-menu-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
echo.
echo  This script will set the boot menu policy back to: %OLD%
echo.
if "%AUTO%"=="0" pause
bcdedit /set {current} bootmenupolicy %OLD% >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the boot menu policy is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the boot setting could not be changed.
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
