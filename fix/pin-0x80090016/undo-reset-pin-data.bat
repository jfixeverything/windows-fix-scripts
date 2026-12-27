@echo off
setlocal
title Undo: PIN error 0x80090016
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the old PIN data folder back, the one the fix set aside.
rem  A fresh Ngc folder that Windows made after the fix is removed
rem  (with any new PIN in it). It reads the note the fix saved:
rem  pin-data-backup.txt. If that file is not there, it changes
rem  nothing.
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
set "NGCP=%windir%\ServiceProfiles\LocalService\AppData\Local\Microsoft"
set "BAK=%~dp0pin-data-backup.txt"
if not exist "%BAK%" goto nobackup
set /p TAG=<"%BAK%"
if not exist "%NGCP%\Ngc.%TAG%" goto nobackup
echo.
echo  This script will put the old PIN data folder back.
echo  A PIN you created after the fix will be removed.
echo.
if "%AUTO%"=="0" pause
if exist "%NGCP%\Ngc" (takeown /f "%NGCP%\Ngc" /r /d y >nul 2>&1 & icacls "%NGCP%\Ngc" /grant *S-1-5-32-544:F /t >nul 2>&1 & rd /s /q "%NGCP%\Ngc")
ren "%NGCP%\Ngc.%TAG%" Ngc
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the old PIN data folder is back in place.
if not "%RC%"=="0" echo  FAIL: the old folder could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no saved PIN data folder was found.
echo.
if "%AUTO%"=="0" pause
exit /b 0
