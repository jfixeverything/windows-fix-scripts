@echo off
setlocal
title Undo: Update error 0x80070BC9
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the "restart required" flag back as it was before the
rem  fix. It reads the copy the fix saved next to itself:
rem  restart-flag-backup.reg.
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
set "BAK=%~dp0restart-flag-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the "restart required" flag back.
echo  Windows Update will ask for a restart again.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the flag is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the flag could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the flag was not set when the fix ran, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
