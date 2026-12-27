@echo off
setlocal
title Undo: Program error 0xc0000022
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the permissions of the program file back the way they
rem  were before the fix, from the copy the fix saved next to
rem  itself: program-permissions-backup.txt.
rem  If that file is not there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "BAK=%~dp0program-permissions-backup.txt"
if not exist "%BAK%" goto nobackup
if not exist "%~dp0program-permissions-folder.txt" goto nobackup
set /p DIR=<"%~dp0program-permissions-folder.txt"
echo.
echo  This script will put the saved permissions back on the program file.
echo  If they blocked the program before, they will block it again.
echo.
if "%AUTO%"=="0" pause
icacls "%DIR%" /restore "%BAK%" /q >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" "%~dp0program-permissions-folder.txt" & echo  PASS: the saved permissions are back on the program file.
if not "%RC%"=="0" echo  FAIL: the permissions could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no saved permissions were found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
