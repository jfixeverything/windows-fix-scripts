@echo off
setlocal
title Undo: Windows Update 0x80072efe
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the TLS 1.2 registry settings back from the copy the fix
rem  saved next to itself: tls12-backup.reg.
rem  WARNING: that switches TLS 1.2 off again, and Windows Update
rem  and many websites will stop working.
rem  If the backup file is not there, it changes nothing.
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
set "BAK=%~dp0tls12-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the saved TLS 1.2 settings back.
echo  WARNING: that switches TLS 1.2 off again.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the settings are back as they were before the fix.
if not "%RC%"=="0" echo  FAIL: the settings could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: tls12-backup.reg was not found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
