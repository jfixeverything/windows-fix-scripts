@echo off
setlocal
title Undo: Windows Update 0x80246007
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Stops the BITS service and sets it back to Disabled, the way it
rem  was before the fix. It reads the note the fix saved next to
rem  itself: bits-start-backup.txt. If that file is not there, or
rem  the service was not disabled before the fix, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0bits-start-backup.txt"
if not exist "%BAK%" goto nobackup
type "%BAK%" | find "DISABLED" >nul || goto nobackup
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo for the fix: Windows Update 0x80246007
echo.
echo  This script will stop BITS and set it to Disabled again.
echo.
if "%AUTO%"=="0" pause
net stop bits /y >nul 2>&1
sc config bits start= disabled >nul
set "RC=1"
sc qc bits | find "DISABLED" >nul && set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: BITS is Disabled again, as it was before the fix.
if "%RC%"=="1" echo  FAIL: the service could not be set back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
:nobackup
echo.
echo  NOTHING TO UNDO: the service was not disabled before the fix,
echo  or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
