@echo off
setlocal
title Fix: Settings will not open
rem ------------------------------------------------------------------
rem  Fixes the Windows Settings app when it does not open, or
rem  opens and closes at once.
rem  Settings is a built-in app. Its registration for your user
rem  account can break after an update or a clean-up tool.
rem  This script:
rem    1. closes Settings if a broken copy is still running
rem    2. registers the Settings app again for your account
rem    3. checks that Windows reports the app as OK
rem  What it did is written to settings-app-report.txt next to
rem  this file. None of your settings is changed, so undo.bat
rem  has nothing to put back.
rem  Run it while signed in as the user who has the problem.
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
set "REP=%~dp0settings-app-report.txt"
echo.
echo  This script registers the Windows Settings app again for your account.
echo  None of your settings is changed.
echo.
if "%AUTO%"=="0" pause
echo Settings app report %DATE% %TIME%> "%REP%"
echo  1. Closing Settings...
taskkill /f /im SystemSettings.exe >> "%REP%" 2>&1
echo  2. Registering the Settings app again...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage windows.immersivecontrolpanel | ForEach-Object { Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppxManifest.xml') }" >> "%REP%" 2>&1
echo  3. Checking the Settings app...
set "RC=1"
powershell -NoProfile -Command "if ((Get-AppxPackage windows.immersivecontrolpanel).Status -eq 'Ok') {exit 0} else {exit 1}" >nul 2>&1 && set "RC=0"
echo Result: %RC% (0 = OK)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: the Settings app is registered and OK.
if "%RC%"=="1" echo  FAIL: Windows does not report the Settings app as OK. See settings-app-report.txt.
echo  Now open Settings: press the Windows key and I.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
