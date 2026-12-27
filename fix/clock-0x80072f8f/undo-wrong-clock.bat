@echo off
setlocal
title Undo: error 0x80072f8f (wrong clock)
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Turns "Set time automatically" off again, the way it was before
rem  the fix. It does not set the clock back to the wrong time.
rem  It reads the note the fix saved next to itself:
rem  time-sync-backup.txt. If that file is not there, or automatic
rem  time was already on before the fix, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0time-sync-backup.txt"
if not exist "%BAK%" goto nobackup
type "%BAK%" | find "NoSync" >nul || goto nobackup
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo for the fix: error 0x80072f8f (wrong clock)
echo.
echo  This script will turn "Set time automatically" off again.
echo  The clock itself is left as it is.
echo.
if "%AUTO%"=="0" pause
reg add "HKLM\SYSTEM\CurrentControlSet\Services\W32Time\Parameters" /v Type /t REG_SZ /d NoSync /f >nul
set "RC=%errorlevel%"
w32tm /config /update >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: automatic time is off again, as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
:nobackup
echo.
echo  NOTHING TO UNDO: automatic time was not off before the fix,
echo  or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
