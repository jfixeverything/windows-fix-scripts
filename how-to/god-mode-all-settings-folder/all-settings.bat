@echo off
setlocal
title All Settings folder
rem ------------------------------------------------------------------
rem  Puts a folder called "All Settings" on your desktop that lists
rem  every Control Panel task in one long, searchable list (often
rem  called "God Mode"). Or removes that folder again.
rem  It is an ordinary empty folder with a special name that Windows
rem  itself understands. Nothing is installed and no setting changes.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = no questions, creates the folder.
rem ------------------------------------------------------------------
set "F=%USERPROFILE%\Desktop\All Settings.{ED7BA470-8E54-465E-825C-99712043E01C}"
set "PICK=1"
echo.
echo  "All Settings" folder on the desktop
echo.
echo    1 = create it
echo    2 = remove it
echo.
if /i not "%~1"=="/auto" choice /c 12 /n /m "  Press 1 or 2: "
if /i not "%~1"=="/auto" set "PICK=%errorlevel%"
echo.
set "RC=1"
if "%PICK%"=="1" (
  if not exist "%F%\" mkdir "%F%"
  if exist "%F%\" set "RC=0"
  if exist "%F%\" echo   The folder "All Settings" is on your desktop. Double-click it.
)
if "%PICK%"=="2" (
  if exist "%F%\" rmdir "%F%"
  if not exist "%F%\" set "RC=0"
  if not exist "%F%\" echo   The folder is gone. No setting was changed.
)
echo.
if "%RC%"=="0" echo  PASS: done.
if "%RC%"=="1" echo  FAIL: the folder could not be changed.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%
