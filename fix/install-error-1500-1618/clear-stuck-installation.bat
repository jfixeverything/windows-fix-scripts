@echo off
setlocal
title Fix: Installer error 1500
rem ------------------------------------------------------------------
rem  Fixes installer error 1500 and error 1618, "Another
rem  installation is in progress", when nothing else is
rem  installing.
rem  Windows Installer notes a running installation in the
rem  registry (the key InProgress). After a crash or a cancelled
rem  setup, the note stays behind and blocks every new setup.
rem  FIRST make sure that no other setup is really running:
rem  close all setup windows, and let Windows Update finish.
rem  This script:
rem    1. saves the note in installer-inprogress-backup.reg
rem       next to this file
rem    2. removes the note
rem    3. stops the Windows Installer service, so it starts
rem       fresh with the next setup
rem  It does not remove any program.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\InProgress"
echo.
echo  Note of a running installation (InProgress):
reg query "%KEY%" >nul 2>&1
if errorlevel 1 (echo    not there) else (echo    THERE)
echo.
echo  Close all setup windows first. This script removes the note,
echo  so that new setups can start again.
echo.
if "%AUTO%"=="0" pause
reg query "%KEY%" >nul 2>&1 && if not exist "%~dp0installer-inprogress-backup.reg" reg export "%KEY%" "%~dp0installer-inprogress-backup.reg" /y >nul
reg delete "%KEY%" /f >nul 2>&1
net stop msiserver >nul 2>&1
set "RC=0"
reg query "%KEY%" >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: no installation is noted as running any more.
if "%RC%"=="1" echo  FAIL: the note could not be removed.
echo  Now run your setup again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
