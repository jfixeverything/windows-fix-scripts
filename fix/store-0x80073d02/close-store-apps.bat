@echo off
setlocal
title Fix: Store error 0x80073D02
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x80073D02, where an app cannot
rem  be updated because it is still running.
rem  Store apps keep running in the background after you close
rem  their window. Windows cannot replace the files of an app
rem  that is running.
rem  This script:
rem    1. lists the Store apps that are running right now
rem    2. ends them (the Microsoft Store itself included)
rem    3. writes the list to closed-store-apps.txt next to this
rem       file
rem  Save your work in Store apps first: Sticky Notes, Mail,
rem  Photos and so on are closed without asking.
rem  Nothing is uninstalled and no setting is changed, so
rem  undo.bat has nothing to put back.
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
set "REP=%~dp0closed-store-apps.txt"
set "Q=Get-Process | Where-Object { $_.Path -like '*\WindowsApps\*' }"
echo.
echo  Store apps that are running right now:
powershell -NoProfile -Command "$p = %Q%; if ($p) { $p | ForEach-Object { '   ' + $_.Name } } else { '   (none)' }"
echo.
echo  This script will end them. Save your work in those apps first.
echo.
if "%AUTO%"=="0" pause
echo Closed Store apps %DATE% %TIME%> "%REP%"
powershell -NoProfile -Command "%Q% | ForEach-Object { $_.Name; Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue }" >> "%REP%" 2>&1
set "RC=0"
powershell -NoProfile -Command "Start-Sleep 2; if (%Q%) {exit 1} else {exit 0}" >nul 2>&1 || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: no Store app is running any more.
if "%RC%"=="1" echo  FAIL: a Store app is still running. Restart the PC and update the app first thing.
echo  Now open the Microsoft Store and update the app again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
