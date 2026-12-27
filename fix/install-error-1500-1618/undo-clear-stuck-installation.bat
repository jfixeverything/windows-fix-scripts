@echo off
setlocal
title Undo: Installer error 1500
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the note of the running installation back as it was
rem  before the fix. It reads the copy the fix saved next to
rem  itself: installer-inprogress-backup.reg.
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
set "BAK=%~dp0installer-inprogress-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the note of the running installation back.
echo  New setups will be blocked again.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the note is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the note could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: there was no note when the fix ran, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
