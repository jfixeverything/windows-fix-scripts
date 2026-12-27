@echo off
setlocal
title Fix: Store error 0x800706D9
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x800706D9, where an app does not
rem  install because the Windows Defender Firewall service is
rem  stopped or disabled.
rem  The Store needs two services to add the firewall rules of a
rem  new app: Base Filtering Engine (BFE) and Windows Defender
rem  Firewall (mpssvc).
rem  This script:
rem    1. shows the state of both services
rem    2. sets both to start automatically
rem    3. starts both
rem    4. checks that both are running
rem  What it did is written to firewall-service-report.txt next
rem  to this file. It does not change any firewall rule.
rem  Automatic start is the Windows default for both services,
rem  so undo.bat has nothing to put back.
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
set "REP=%~dp0firewall-service-report.txt"
echo.
echo  The two services the Store needs:
for /f "tokens=4" %%A in ('sc query BFE ^| find "STATE"') do echo    Base Filtering Engine       %%A
for /f "tokens=4" %%A in ('sc query mpssvc ^| find "STATE"') do echo    Windows Defender Firewall   %%A
echo.
echo  This script sets both to start automatically, and starts them.
echo.
if "%AUTO%"=="0" pause
echo Firewall service report %DATE% %TIME%> "%REP%"
sc config BFE start= auto >> "%REP%" 2>&1
sc config mpssvc start= auto >> "%REP%" 2>&1
net start BFE >> "%REP%" 2>&1
net start mpssvc >> "%REP%" 2>&1
set "RC=0"
sc query BFE | find "RUNNING" >nul || set "RC=1"
sc query mpssvc | find "RUNNING" >nul || set "RC=1"
echo Result: %RC% (0 = both running)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: Base Filtering Engine and Windows Defender Firewall are running.
if "%RC%"=="1" echo  FAIL: a service could not be started. A security program or a policy may be blocking it.
echo  Now install the app from the Microsoft Store again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
