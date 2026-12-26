@echo off
setlocal
title Undo: Activation check
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  The how-to only read the licence information; it changed nothing
rem  on the PC and activated nothing. The one thing it left behind is
rem  the report activation.txt on your desktop. This file deletes that
rem  report and nothing else.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
rem --- Ask Windows where your desktop is, the same way the how-to does ---
set "DESK=%USERPROFILE%\Desktop"
for /f "usebackq delims=" %%d in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESK=%%d"
set "F=%DESK%\activation.txt"

echo.
echo  Undo: Activation check
echo.
echo  The how-to only read information. It changed nothing on the PC.
echo  The one thing it left behind is the report on your desktop:
echo    "%F%"
echo.

if not exist "%F%" goto nofile
rem --- Only delete it if it is the report from the how-to ---
"%SystemRoot%\System32\find.exe" "Windows activation on " "%F%" >nul 2>&1
if errorlevel 1 goto notours

echo  This script will delete that report. Nothing else.
echo.
if "%AUTO%"=="0" pause
del /f /q "%F%" >nul 2>&1
if exist "%F%" goto fail
echo  PASS: activation.txt is removed from your desktop.
goto endok

:nofile
echo  NOTHING TO UNDO: there is no activation.txt on your desktop.
goto endok
:notours
echo  NOTHING TO UNDO: the activation.txt on your desktop was not made by the how-to. It is left alone.
:endok
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:fail
echo  FAIL: activation.txt could not be deleted. Close it if it is open, then run this file again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1
