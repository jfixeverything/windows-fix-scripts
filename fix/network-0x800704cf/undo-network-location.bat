@echo off
setlocal
title Undo: Network error 0x800704cf
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Unticks "Client for Microsoft Networks" again on the adapters
rem  where it was unticked before the fix. It reads the note the
rem  fix saved next to itself: network-client-backup.txt.
rem  If that file is not there, or is empty, it changes nothing.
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
set "BAK=%~dp0network-client-backup.txt"
if not exist "%BAK%" goto nobackup
for %%S in ("%BAK%") do if %%~zS==0 goto nobackup
echo.
echo  This script will untick "Client for Microsoft Networks" again on:
for /f "usebackq delims=" %%A in ("%BAK%") do echo    %%A
echo  Shared folders will stop opening again.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
for /f "usebackq delims=" %%A in ("%BAK%") do (powershell -NoProfile -Command "Disable-NetAdapterBinding -Name '%%A' -ComponentID ms_msclient" || set "RC=1")
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the adapters are set as they were before the fix.
if not "%RC%"=="0" echo  FAIL: an adapter could not be set back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: it was not unticked on any adapter before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
