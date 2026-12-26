@echo off
setlocal
title Fix: clock will not sync (0x80070426)
rem ------------------------------------------------------------------
rem  Fixes "The service has not been started. (0x80070426)" when the
rem  clock will not synchronize.
rem  Sets the Windows Time service back to Manual (the Windows default),
rem  starts it, and asks it to synchronize the clock once.
rem  Changes nothing else.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-time-sync-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: clock will not sync - "The service has not been started. (0x80070426)"
echo.
echo  Windows Time service right now:
sc qc w32time | find "START_TYPE"
echo.
echo  This script will:
echo    1. Set the Windows Time service to Manual (the default)
echo    2. Start the service
echo    3. Ask it to synchronize the clock once
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
sc qc w32time | find "START_TYPE" >> "%LOG%"

rem --- Save how the service was before the fix, so undo.bat can put it back ---
if exist "%~dp0time-sync-before.txt" goto beforesaved
sc qc w32time | find "START_TYPE" > "%~dp0time-sync-before.txt"
sc query w32time | find "STATE" >> "%~dp0time-sync-before.txt"
:beforesaved
sc config w32time start= demand >> "%LOG%" 2>&1
sc query w32time | find "RUNNING" >nul
if errorlevel 1 net start w32time >> "%LOG%" 2>&1
echo.
echo  Synchronizing the clock:
w32tm /resync
w32tm /resync >> "%LOG%" 2>&1

set "RESULT=PASS"
sc query w32time | find "RUNNING" >nul || set "RESULT=FAIL"
sc qc w32time | find "DISABLED" >nul && set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the Windows Time service is running.
if "%RESULT%"=="FAIL" echo  FAIL: the service did not start. See fix-time-sync-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
