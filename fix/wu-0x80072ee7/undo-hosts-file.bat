@echo off
setlocal
title Undo: Windows Update 0x80072ee7
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the hosts file back exactly as it was before the fix,
rem  from the copy the fix saved next to itself: hosts-backup.txt.
rem  If that file is not there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0hosts-backup.txt"
if not exist "%BAK%" goto nobackup
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo for the fix: Windows Update 0x80072ee7
echo.
echo  This script will put the saved hosts file back.
echo.
if "%AUTO%"=="0" pause
copy /y "%BAK%" "%windir%\System32\drivers\etc\hosts" >nul
set "RC=%errorlevel%"
ipconfig /flushdns >nul
echo.
if "%RC%"=="0" echo  PASS: the hosts file is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the hosts file could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
:nobackup
echo.
echo  NOTHING TO UNDO: hosts-backup.txt was not found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
