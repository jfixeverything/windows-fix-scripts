@echo off
setlocal
title Fix: could not start the repair service
rem ------------------------------------------------------------------
rem  Fixes "Windows Resource Protection could not start the repair
rem  service" when you run  sfc /scannow.
rem  Sets the Windows Modules Installer service (TrustedInstaller)
rem  back to Manual, which is the Windows default, and starts it.
rem  Changes nothing else. It does not run the scan for you.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-repair-service-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "Windows Resource Protection could not start the repair service"
echo.
echo  Windows Modules Installer service right now:
sc qc TrustedInstaller | find "START_TYPE"
echo.
echo  This script will:
echo    1. Set the Windows Modules Installer service to Manual (the default)
echo    2. Start it once, to prove that it can start
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
sc qc TrustedInstaller | find "START_TYPE" >> "%LOG%"

rem --- For undo.bat: remember the start type from before the fix (first run only) ---
if not exist "%~dp0repair-service-before.txt" sc qc TrustedInstaller | find "START_TYPE" > "%~dp0repair-service-before.txt"
sc config TrustedInstaller start= demand >> "%LOG%" 2>&1
set "RESULT=PASS"
sc query TrustedInstaller | find "RUNNING" >nul
if not errorlevel 1 goto started
net start TrustedInstaller >> "%LOG%" 2>&1
if errorlevel 1 set "RESULT=FAIL"
:started
sc qc TrustedInstaller | find "DEMAND_START" >nul || set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the repair service starts again. Now run:  sfc /scannow
if "%RESULT%"=="FAIL" echo  FAIL: the service did not start. See fix-repair-service-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
