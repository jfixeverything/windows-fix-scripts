@echo off
setlocal
title Undo: Internet check
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  "Internet check" only tests. It changes no setting, so there is
rem  nothing to put back. The one thing it leaves behind is its report,
rem  network-check.txt, next to itself. This file deletes that report
rem  and nothing else. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0network-check.txt"

if exist "%OUT%" goto havereport
echo.
echo  NOTHING TO UNDO: there is no network-check.txt next to this file,
echo  and "Internet check" changes no settings.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havereport

echo.
echo  Undo for: Internet check
echo.
echo  "Internet check" changed no settings. This script will only delete
echo  the report it made:
echo    "%OUT%"
echo.
if "%AUTO%"=="0" pause

del /q /f "%OUT%" >nul 2>&1
echo.
if exist "%OUT%" goto failed
echo  PASS: the report network-check.txt is deleted. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:failed
echo  FAIL: network-check.txt could not be deleted. Close it if it is open
echo  in Notepad, then run this file again.
echo.
if "%AUTO%"=="0" pause
exit /b 1
