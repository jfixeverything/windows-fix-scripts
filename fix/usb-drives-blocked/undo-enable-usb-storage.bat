@echo off
setlocal
title Undo: USB drive blocked
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the USBSTOR start value back as it was before the
rem  fix. It reads the note the fix saved next to itself:
rem  usb-storage-backup.txt.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR"
set "BAK=%~dp0usb-storage-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if "%OLD%"=="ABSENT" goto nobackup
echo.
echo  This script will put the USB storage setting back as before the fix.
echo.
if "%AUTO%"=="0" pause
reg add "%KEY%" /v Start /t REG_DWORD /d %OLD% /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the setting is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
