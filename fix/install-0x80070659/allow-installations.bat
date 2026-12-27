@echo off
setlocal
title Fix: Install error 0x80070659
rem ------------------------------------------------------------------
rem  Fixes error 0x80070659 (also shown as Error 1625), "This
rem  installation is forbidden by system policy", when you install
rem  a program or an update.
rem  A policy value, DisableMSI, switches the Windows Installer
rem  off. On a home PC it is a leftover from a tweak tool, a
rem  kiosk setup or malware.
rem  This script:
rem    1. saves the Windows Installer policy key to
rem       installer-policy-backup.reg next to this file
rem    2. removes the value DisableMSI
rem  It installs nothing itself.
rem  Do not run it on a PC managed by your company.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer"
echo.
echo  Policy that forbids installations:
reg query "%KEY%" /v DisableMSI 2>nul | find "REG_"
if errorlevel 1 echo    (not set)
echo.
echo  This script will save the policy key to a backup file and remove that value.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" /v DisableMSI >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0installer-policy-backup.reg" reg export "%KEY%" "%~dp0installer-policy-backup.reg" /y >nul
reg delete "%KEY%" /v DisableMSI /f >nul || set "RC=1"
:verify
reg query "%KEY%" /v DisableMSI >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: installations are allowed again.
if "%RC%"=="1" echo  FAIL: the policy could not be removed.
echo  Now run your installer again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
