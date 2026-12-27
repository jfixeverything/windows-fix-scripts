@echo off
setlocal
title Fix: Update error 0x80070BC9
rem ------------------------------------------------------------------
rem  Fixes Windows Update error 0x80070BC9, where a pending
rem  restart blocks every other update.
rem  RESTART THE PC FIRST. That alone is the cure most of the
rem  time. Use this file only if the error is still there after
rem  a restart: then the "restart required" flag of Windows
rem  Update is stale.
rem  This script:
rem    1. saves the flag in restart-flag-backup.reg next to this
rem       file
rem    2. removes the flag from the registry
rem  It does not touch any update or any other setting.
rem  Needs administrator rights (it asks for them).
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired"
echo.
echo  "Restart required" flag of Windows Update:
reg query "%KEY%" >nul 2>&1
if errorlevel 1 (echo    not set) else (echo    SET)
echo.
echo  Did you restart the PC already? Use this file only if the error
echo  is still there after a restart. It removes the stale flag.
echo.
if "%AUTO%"=="0" pause
reg query "%KEY%" >nul 2>&1 && if not exist "%~dp0restart-flag-backup.reg" reg export "%KEY%" "%~dp0restart-flag-backup.reg" /y >nul
reg delete "%KEY%" /f >nul 2>&1
set "RC=0"
reg query "%KEY%" >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the "restart required" flag is gone.
if "%RC%"=="1" echo  FAIL: the flag could not be removed.
echo  Now open Windows Update and choose Check for updates.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
