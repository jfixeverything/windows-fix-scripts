@echo off
setlocal
title Undo: Camera error 0xA00F4244
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the camera privacy settings back the way they were
rem  before the fix, from the camera-backup-*.reg files the fix
rem  saved next to itself.
rem  If those files are not there, it changes nothing.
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
if not exist "%~dp0camera-backup-*.reg" goto nobackup
echo.
echo  This script will put the camera privacy settings back as they were.
echo  If the camera was blocked before the fix, it will be blocked again.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
for %%F in ("%~dp0camera-backup-*.reg") do (reg import "%%F" >nul 2>&1 || set "RC=1")
echo.
if "%RC%"=="0" del "%~dp0camera-backup-*.reg" & echo  PASS: the camera privacy settings are back as before the fix.
if not "%RC%"=="0" echo  FAIL: a setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no camera-backup files were found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
