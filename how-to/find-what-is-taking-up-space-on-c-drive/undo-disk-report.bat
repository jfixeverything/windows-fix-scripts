@echo off
setlocal
title Undo: Disk report
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  The disk report file changes nothing on the PC. The only thing it
rem  leaves behind is the report, disk-report.txt, next to itself.
rem  This file deletes that report and nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0disk-report.txt"

echo.
echo  Undo: Disk report
echo.
if exist "%OUT%" goto havefile
echo  NOTHING TO UNDO: there is no disk-report.txt next to this file.
echo  The disk report only reads sizes, so nothing else was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
echo  This script will delete the report that the disk report file made:
echo    %OUT%
echo  Nothing else is touched. No other file is deleted.
echo.
if "%AUTO%"=="0" pause

del /f /q "%OUT%" >nul 2>&1

set "RESULT=PASS"
if exist "%OUT%" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: disk-report.txt is deleted. Nothing else was changed.
if "%RESULT%"=="FAIL" echo  FAIL: disk-report.txt could not be deleted. Close it in Notepad and try again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
