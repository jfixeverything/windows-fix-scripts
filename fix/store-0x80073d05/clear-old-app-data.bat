@echo off
setlocal
title Fix: Store error 0x80073D05
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x80073D05, where an app does not
rem  install again because Windows cannot delete its old data.
rem  Every Store app keeps its data in a folder of its own under
rem  AppData\Local\Packages. When an app is removed, that folder
rem  is sometimes left behind, and blocks the next install.
rem  This script:
rem    1. lists the data folders of apps that are NOT installed
rem    2. moves them to AppData\Local\Packages-leftovers-backup
rem  Folders of installed apps are not touched. Nothing is
rem  deleted: undo.bat moves the folders back.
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
set "Q=$i = (Get-AppxPackage).PackageFamilyName; Get-ChildItem (Join-Path $env:LOCALAPPDATA 'Packages') -Directory | Where-Object { $_.Name -match '^[\w.\-]+_[a-z0-9]{13}$' -and $i -notcontains $_.Name }"
set "BAK=%LOCALAPPDATA%\Packages-leftovers-backup"
echo.
echo  Data folders of apps that are not installed:
powershell -NoProfile -Command "$l = & { %Q% }; if ($l) { $l | ForEach-Object { '   ' + $_.Name } } else { '   (none)' }"
echo.
echo  This script will move them to a backup folder. Nothing is deleted.
echo.
if "%AUTO%"=="0" pause
powershell -NoProfile -Command "$b = $env:LOCALAPPDATA + '\Packages-leftovers-backup'; $l = & { %Q% }; if ($l) { New-Item -ItemType Directory -Force $b | Out-Null; $l | ForEach-Object { Move-Item -LiteralPath $_.FullName -Destination $b -Force } }"
set "RC=0"
powershell -NoProfile -Command "if (& { %Q% }) {exit 1} else {exit 0}" >nul 2>&1 || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: no leftover app data folder is in the way any more.
if "%RC%"=="1" echo  FAIL: a folder could not be moved. Restart the PC and run this file again.
echo  Now install the app from the Microsoft Store again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
