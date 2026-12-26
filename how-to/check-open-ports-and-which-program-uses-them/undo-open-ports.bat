@echo off
setlocal
title Undo: Open ports
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  "Open ports" only reads. It changes no setting and closes no
rem  port, so there is nothing to put back. The one thing it leaves
rem  behind is its list, open-ports.txt, on your desktop. This file
rem  deletes that list and nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

rem --- Ask Windows where your desktop is (it can be inside OneDrive) ---
set "DESK=%USERPROFILE%\Desktop"
for /f "usebackq delims=" %%d in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESK=%%d"
set "OUT=%DESK%\open-ports.txt"

if exist "%OUT%" goto havelist
echo.
echo  NOTHING TO UNDO: there is no open-ports.txt on your desktop,
echo  and "Open ports" changes no settings.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havelist

echo.
echo  Undo for: Open ports
echo.
echo  "Open ports" changed no settings. This script will only delete
echo  the list it made:
echo    "%OUT%"
echo.
if "%AUTO%"=="0" pause

del /q /f "%OUT%" >nul 2>&1
echo.
if exist "%OUT%" goto failed
echo  PASS: the list open-ports.txt is deleted. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:failed
echo  FAIL: open-ports.txt could not be deleted. Close it if it is open
echo  in Notepad, then run this file again.
echo.
if "%AUTO%"=="0" pause
exit /b 1
