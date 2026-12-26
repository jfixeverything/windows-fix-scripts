@echo off
setlocal
title Undo: PC specs
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Deletes the report pc-specs.txt that fix.bat saved next to itself.
rem  That report is the only thing the fix made. The fix changed no
rem  setting on the PC, so there is nothing else to put back.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0pc-specs.txt"

echo.
echo  Undo: PC specs
echo.
if not exist "%OUT%" goto nothing

echo  The fix only read information and saved it as a report.
echo.
echo  This script will:
echo    1. Delete the report pc-specs.txt next to this file
echo.
echo  If you copied the report somewhere else, that copy is not touched.
echo.
if "%AUTO%"=="0" pause

del /f /q "%OUT%" >nul 2>&1

set "RESULT=PASS"
if exist "%OUT%" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the report pc-specs.txt is deleted. Nothing else had been changed.
if "%RESULT%"=="FAIL" echo  FAIL: pc-specs.txt could not be deleted. Close it in Notepad and try again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: there is no pc-specs.txt next to this file, and the fix
echo  changed no setting on the PC. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
