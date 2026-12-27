@echo off
setlocal
title Undo: Network error 0x80070035
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the services that were disabled before the fix back to
rem  Disabled. It reads the note the fix saved next to itself:
rem  network-services-backup.txt. If that file is not there, or
rem  nothing was disabled before the fix, it changes nothing.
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
set "BAK=%~dp0network-services-backup.txt"
if not exist "%BAK%" goto nobackup
set "OLD="
for /f "tokens=1* delims=:" %%A in ('type "%BAK%"') do set "OLD=%%B"
if not defined OLD goto nobackup
echo.
echo  This script will disable these services again:%OLD%
echo.
if "%AUTO%"=="0" pause
set "RC=0"
for %%S in (%OLD%) do (
  net stop %%S /y >nul 2>&1
  sc config %%S start= disabled >nul || set "RC=1"
)
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the services are disabled again, as before the fix.
if "%RC%"=="1" echo  FAIL: a service could not be set back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no service was disabled before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
