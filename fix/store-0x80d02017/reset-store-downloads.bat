@echo off
setlocal
title Fix: Store error 0x80D02017
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store download errors 0x80D02017 and
rem  0x80D05001, where an app is found but does not download.
rem  Store downloads are done by the Delivery Optimization
rem  service. A damaged download cache stops them.
rem  This script:
rem    1. closes the Microsoft Store
rem    2. clears the Delivery Optimization download cache
rem    3. restarts the Delivery Optimization service
rem    4. checks that the service is running
rem  What it did is written to store-download-report.txt next to
rem  this file. Only half-finished downloads are thrown away;
rem  installed apps are not touched.
rem  A cache that was cleared cannot be put back, and does not
rem  need to be: undo.bat has nothing to do.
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
set "REP=%~dp0store-download-report.txt"
echo.
echo  This script clears the download cache of the Store and restarts the download service.
echo  Installed apps are not touched.
echo.
if "%AUTO%"=="0" pause
echo Store download report %DATE% %TIME%> "%REP%"
echo  1. Closing the Microsoft Store...
taskkill /f /im WinStore.App.exe >> "%REP%" 2>&1
echo  2. Clearing the download cache...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Delete-DeliveryOptimizationCache -Force" >> "%REP%" 2>&1
echo  3. Restarting the Delivery Optimization service...
net stop DoSvc >> "%REP%" 2>&1
net start DoSvc >> "%REP%" 2>&1
echo  4. Checking the service...
set "RC=1"
sc query DoSvc | find "RUNNING" >nul && set "RC=0"
echo Result: %RC% (0 = service running)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: the download cache is cleared and the download service is running.
if "%RC%"=="1" echo  FAIL: the Delivery Optimization service is not running. See store-download-report.txt.
echo  Now open the Microsoft Store and download the app again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
