@echo off
setlocal
title Undo: Disk health
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  fix.bat only reads and changes nothing on the PC. The one thing it
rem  leaves behind is the report disk-health.txt on your desktop.
rem  This file deletes that report and nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: remove the disk health report from the desktop
echo.
powershell -NoProfile -Command "if (Test-Path -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'disk-health.txt')) { exit 0 } else { exit 1 }"
if errorlevel 1 goto nothing

echo  This script will delete disk-health.txt from your desktop.
echo  Nothing else is changed. Your disks are not touched.
echo.
if "%AUTO%"=="0" pause

powershell -NoProfile -Command "Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'disk-health.txt') -Force" >nul 2>&1

rem --- Check: is the report gone? ---
set "RESULT=PASS"
powershell -NoProfile -Command "if (Test-Path -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) 'disk-health.txt')) { exit 0 } else { exit 1 }"
if not errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: disk-health.txt is removed from the desktop.
if "%RESULT%"=="FAIL" echo  FAIL: disk-health.txt could not be deleted. Close it if it is open and try again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: there is no disk-health.txt on the desktop. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
