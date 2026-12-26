@echo off
setlocal
title Undo: Windows version
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Deletes the report windows-version.txt that fix.bat saved on your
rem  desktop. That report is the only thing the fix made. The fix
rem  changed no setting on the PC, so there is nothing else to put back.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%USERPROFILE%\Desktop\windows-version.txt"

echo.
echo  Undo: Windows version
echo.
if not exist "%OUT%" goto nothing

echo  The fix only read information and saved it as a report.
echo.
echo  This script will:
echo    1. Delete the report windows-version.txt from your desktop
echo.
echo  If you copied the report somewhere else, that copy is not touched.
echo.
if "%AUTO%"=="0" pause

del /f /q "%OUT%" >nul 2>&1

set "RESULT=PASS"
if exist "%OUT%" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the report windows-version.txt is deleted. Nothing else had been changed.
if "%RESULT%"=="FAIL" echo  FAIL: windows-version.txt could not be deleted. Close it in Notepad and try again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: there is no windows-version.txt on your desktop, and the
echo  fix changed no setting on the PC. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
