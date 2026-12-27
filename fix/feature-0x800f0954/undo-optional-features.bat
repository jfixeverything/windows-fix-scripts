@echo off
setlocal
title Undo: Feature error 0x800F0954
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the policy value RepairContentServerSource back to what
rem  it was before the fix. It reads the note the fix saved next
rem  to itself: feature-source-backup.txt.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing"
set "BAK=%~dp0feature-source-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if "%OLD%"=="0x2" goto nobackup
echo.
echo  This script will put the old policy value back.
echo.
if "%AUTO%"=="0" pause
if "%OLD%"=="ABSENT" (reg delete "%KEY%" /v RepairContentServerSource /f >nul 2>&1) else (reg add "%KEY%" /v RepairContentServerSource /t REG_DWORD /d %OLD% /f >nul)
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the policy value is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the policy value could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the value was already set before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
