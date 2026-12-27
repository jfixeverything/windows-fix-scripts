@echo off
setlocal
title Undo: Drives missing as admin
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the value back as it was before the fix. It reads the
rem  note the fix saved next to itself:
rem  linked-connections-backup.txt.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
set "BAK=%~dp0linked-connections-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
echo.
echo  This script will put the value back as it was before the fix.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
if "%OLD%"=="ABSENT" (reg delete "%KEY%" /v EnableLinkedConnections /f >nul 2>&1) else (reg add "%KEY%" /v EnableLinkedConnections /t REG_DWORD /d %OLD% /f >nul || set "RC=1")
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the value is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the value could not be put back.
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
