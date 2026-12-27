@echo off
setlocal
title Fix: Windows Update 0x80246007
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80246007 and 0x80200056, which
rem  mean an update could not be downloaded. Windows downloads
rem  updates through a service called BITS (Background Intelligent
rem  Transfer Service). If it is disabled, nothing downloads.
rem  This script sets BITS back to Automatic and starts it.
rem  It notes the old setting in bits-start-backup.txt next to this
rem  file, so undo.bat can put it back.
rem  It changes nothing else.
rem  Needs administrator rights (it asks for them).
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
set "OLD=OTHER"
sc qc bits | find "DISABLED" >nul && set "OLD=DISABLED"
echo.
echo  BITS download service right now:
for /f "tokens=2 delims=:" %%A in ('sc qc bits ^| find "START_TYPE"') do echo    Startup type :%%A
for /f "tokens=2 delims=:" %%A in ('sc query bits ^| find "STATE"') do echo    State        :%%A
echo.
echo  This script will set it to Automatic and start it.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first note, a second run must not overwrite it ---
if not exist "%~dp0bits-start-backup.txt" echo %OLD%>"%~dp0bits-start-backup.txt"
sc config bits start= auto >nul
net start bits >nul 2>&1
set "RC=0"
sc qc bits | find "DISABLED" >nul && set "RC=1"
sc query bits | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the BITS service is Automatic and running.
if "%RC%"=="1" echo  FAIL: the service is still disabled or does not start.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
