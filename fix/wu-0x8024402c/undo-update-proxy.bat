@echo off
setlocal
title Undo: Windows Update 0x8024402c
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the WinHTTP proxy server that was set before the fix.
rem  It reads the note the fix saved next to itself:
rem  winhttp-proxy-backup.txt. If that file is not there, no proxy
rem  was set before the fix and it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0winhttp-proxy-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo for the fix: Windows Update 0x8024402c
echo.
echo  This script will set the WinHTTP proxy back to: %OLD%
echo.
if "%AUTO%"=="0" pause
netsh winhttp set proxy proxy-server="%OLD%" >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the old proxy setting is back.
if not "%RC%"=="0" echo  FAIL: the proxy setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
:nobackup
echo.
echo  NOTHING TO UNDO: no proxy was set before the fix.
echo.
if "%AUTO%"=="0" pause
exit /b 0
