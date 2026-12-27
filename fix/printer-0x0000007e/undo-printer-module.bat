@echo off
setlocal
title Undo: Printer error 0x0000007e
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the printer entries back the way they were before the
rem  fix, from the copy the fix saved next to itself:
rem  printer-bidi-backup.reg, and restarts the Print Spooler.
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
set "BAK=%~dp0printer-bidi-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the saved printer entries back.
echo  The printer error may come back with them.
echo.
if "%AUTO%"=="0" pause
net stop spooler /y >nul 2>&1
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
net start spooler >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the printer entries are back as they were before the fix.
if not "%RC%"=="0" echo  FAIL: the entries could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no printer had a BIDI entry before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
