@echo off
setlocal
title Undo: Network is empty
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the two discovery services back to how they were
rem  before the fix. It reads the note the fix saved next to
rem  itself: discovery-services-backup.txt.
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
set "BAK=%~dp0discovery-services-backup.txt"
if not exist "%BAK%" goto nobackup
for /f "usebackq tokens=1,2" %%A in ("%BAK%") do (set "S1=%%A" & set "S2=%%B")
echo.
echo  This script will set the two discovery services back as before the fix.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
call :put fdPHost %S1%
call :put FDResPub %S2%
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: both services are set as before the fix.
if not "%RC%"=="0" echo  FAIL: a service could not be set back.
goto done
:put
set "M=demand"
if "%2"=="2" set "M=auto"
if "%2"=="4" set "M=disabled"
if "%2"=="4" net stop %1 /y >nul 2>&1
sc config %1 start= %M% >nul || set "RC=1"
exit /b
:done
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
