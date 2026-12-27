@echo off
setlocal
title Undo: Windows Update 0x80070103
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches driver updates through Windows Update back to the
rem  way they were before the fix. It reads the note the fix
rem  saved next to itself: driver-updates-backup.txt.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"
set "BAK=%~dp0driver-updates-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if "%OLD%"=="0x1" goto nobackup
echo.
echo  This script will let Windows Update offer drivers again.
echo.
if "%AUTO%"=="0" pause
if "%OLD%"=="ABSENT" (reg delete "%KEY%" /v ExcludeWUDriversInQualityUpdate /f >nul 2>&1) else (reg add "%KEY%" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d %OLD% /f >nul)
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the setting is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: driver updates were already switched off before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
