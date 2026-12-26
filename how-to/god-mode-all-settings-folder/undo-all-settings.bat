@echo off
setlocal
title Undo: All Settings folder
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Removes the "All Settings" folder that fix.bat put on your desktop.
rem  It is an empty folder with a special name, so nothing of yours is
rem  deleted and no setting changes. If you used fix.bat to remove the
rem  folder and want it back, run fix.bat again and press 1.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "F=%USERPROFILE%\Desktop\All Settings.{ED7BA470-8E54-465E-825C-99712043E01C}"

echo.
echo  Undo: "All Settings" folder on the desktop
echo.
if not exist "%F%\" goto nothing

echo  This script will:
echo    1. Remove the folder "All Settings" from your desktop
echo.
echo  The folder is empty. No setting on the PC changes.
echo.
if "%AUTO%"=="0" pause

rem --- rmdir only removes an empty folder, so it cannot delete files of yours ---
rmdir "%F%" >nul 2>&1

set "RESULT=PASS"
if exist "%F%\" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the folder "All Settings" is gone. No setting was changed.
if "%RESULT%"=="FAIL" echo  FAIL: the folder could not be removed. Delete it by hand: right-click it, Delete.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: there is no "All Settings" folder on your desktop.
echo  The fix changed no setting on the PC. Nothing was changed.
echo  If you removed the folder with fix.bat and want it back, run fix.bat
echo  again and press 1.
echo.
if "%AUTO%"=="0" pause
exit /b 0
