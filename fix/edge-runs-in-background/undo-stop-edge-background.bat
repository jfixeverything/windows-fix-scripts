@echo off
setlocal
title Undo: Edge in background
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the two Edge policies back as they were before the
rem  fix. It reads the note the fix saved next to itself:
rem  edge-background-backup.txt.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Edge"
set "BAK=%~dp0edge-background-backup.txt"
if not exist "%BAK%" goto nobackup
for /f "usebackq tokens=1,2" %%A in ("%BAK%") do (set "O1=%%A" & set "O2=%%B")
echo.
echo  This script will put the Edge policies back as before the fix.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
if "%O1%"=="ABSENT" (reg delete "%KEY%" /v StartupBoostEnabled /f >nul 2>&1) else (reg add "%KEY%" /v StartupBoostEnabled /t REG_DWORD /d %O1% /f >nul || set "RC=1")
if "%O2%"=="ABSENT" (reg delete "%KEY%" /v BackgroundModeEnabled /f >nul 2>&1) else (reg add "%KEY%" /v BackgroundModeEnabled /t REG_DWORD /d %O2% /f >nul || set "RC=1")
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the policies are back as before the fix.
if not "%RC%"=="0" echo  FAIL: a value could not be put back.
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
