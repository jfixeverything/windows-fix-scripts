@echo off
setlocal
title Undo: Disk check
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  The how-to ran the read-only disk check; it repaired and changed
rem  nothing on the drive. The one thing it left behind is the report
rem  disk-check.txt on your desktop. This file deletes that report and
rem  nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
if not defined OUT set "OUT=%USERPROFILE%\Desktop\disk-check.txt"

echo.
echo  Undo: Disk check
echo.
echo  The how-to only looked at drive C:. It repaired and changed nothing.
echo  The one thing it left behind is the report on your desktop:
echo    "%OUT%"
echo.

if not exist "%OUT%" goto nofile

echo  This script will delete that report. Nothing else.
echo.
if "%AUTO%"=="0" pause
del /f /q "%OUT%" >nul 2>&1
if exist "%OUT%" goto fail
echo  PASS: disk-check.txt is removed from your desktop.
goto endok

:nofile
echo  NOTHING TO UNDO: there is no disk-check.txt on your desktop.
echo  If you approved the administrator prompt of the how-to with another
echo  account, the report is on the desktop of that account.
:endok
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:fail
echo  FAIL: disk-check.txt could not be deleted. Close it if it is open, then run this file again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1
