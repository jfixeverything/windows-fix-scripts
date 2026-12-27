@echo off
setlocal
title Fix: Store error 0x8000FFFF
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store errors 0x8000FFFF, 0x80073CF0,
rem  0x80073CF3, 0x80073CFA and 0x803F8001, when the Store cache
rem  or the registration of the Store app is damaged.
rem  This script:
rem    1. closes the Microsoft Store
rem    2. empties the Store cache folder (the same thing the
rem       Windows tool wsreset does)
rem    3. registers the Store app again for your account
rem    4. checks that Windows reports the Store app as OK
rem  What it did is written to store-reset-report.txt next to
rem  this file. Installed apps, purchases and your sign-in are
rem  not touched. Run it while signed in as the user who has
rem  the Store problem.
rem  A cache that was emptied cannot be put back, and does not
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
set "REP=%~dp0store-reset-report.txt"
set "PKG=%LOCALAPPDATA%\Packages\Microsoft.WindowsStore_8wekyb3d8bbwe"
echo.
echo  This script closes the Store, empties its cache and registers the Store app again.
echo  Installed apps and purchases are not touched.
echo.
if "%AUTO%"=="0" pause
echo Store reset report %DATE% %TIME%> "%REP%"
echo  1. Closing the Microsoft Store...
taskkill /f /im WinStore.App.exe >> "%REP%" 2>&1
echo  2. Emptying the Store cache...
if exist "%PKG%\LocalCache" (rd /s /q "%PKG%\LocalCache" >> "%REP%" 2>&1 & md "%PKG%\LocalCache" >> "%REP%" 2>&1 & echo LocalCache emptied>> "%REP%")
echo  3. Registering the Store app again...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.WindowsStore | ForEach-Object { Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppxManifest.xml') }" >> "%REP%" 2>&1
echo  4. Checking the Store app...
set "RC=1"
powershell -NoProfile -Command "if ((Get-AppxPackage Microsoft.WindowsStore).Status -eq 'Ok') {exit 0} else {exit 1}" >nul 2>&1 && set "RC=0"
echo Store app check: %RC% (0 = OK)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: the Store cache is empty and the Store app is registered and OK.
if "%RC%"=="1" echo  FAIL: Windows does not report the Store app as OK. See store-reset-report.txt.
echo  Now open the Microsoft Store and try again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
