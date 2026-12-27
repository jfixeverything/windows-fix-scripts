@echo off
setlocal
title Undo: Network error 0x80070043
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the list of network providers back the way it was
rem  before the fix, from the copy the fix saved next to itself:
rem  network-providers-backup.reg.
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
set "BAK=%~dp0network-providers-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the saved list of network providers back.
echo  Shared folders will stop opening again.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the list is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the list could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the list was already complete before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
