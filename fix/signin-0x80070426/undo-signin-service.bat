@echo off
setlocal
title Undo: Sign-in error 0x80070426
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Stops the Microsoft Account Sign-in Assistant and sets it back
rem  to Disabled, the way it was before the fix. It reads the note
rem  the fix saved next to itself: signin-service-backup.txt.
rem  If that file is not there, or the service was not disabled
rem  before the fix, it changes nothing.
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
set "BAK=%~dp0signin-service-backup.txt"
if not exist "%BAK%" goto nobackup
type "%BAK%" | find "DISABLED" >nul || goto nobackup
echo.
echo  This script will stop the sign-in service and disable it again.
echo.
if "%AUTO%"=="0" pause
net stop wlidsvc /y >nul 2>&1
sc config wlidsvc start= disabled >nul
set "RC=1"
sc qc wlidsvc | find "DISABLED" >nul && set "RC=0"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the service is Disabled again, as before the fix.
if "%RC%"=="1" echo  FAIL: the service could not be set back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the service was not disabled before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
