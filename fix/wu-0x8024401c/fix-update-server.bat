@echo off
setlocal
title Fix: Windows Update 0x8024401c
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x8024401c and 0x80244022, which
rem  mean the update server did not answer.
rem  On a PC that once belonged to a company (or was set up with
rem  a company image), a leftover policy can still send Windows to
rem  the company update server, which you cannot reach at home.
rem  This script:
rem    1. saves the Windows Update policy key to
rem       update-policy-backup.reg next to this file
rem    2. removes the three values that name the old server
rem    3. restarts the Windows Update service
rem  Do not run it on a PC that is still managed by a company.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"
echo.
echo  Update server set by policy:
reg query "%KEY%" /v WUServer 2>nul | find "REG_"
if errorlevel 1 echo    (none - Windows uses Microsoft's servers)
echo.
echo  This script will save the policy to a backup file and remove the old server.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" /v WUServer >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0update-policy-backup.reg" reg export "%KEY%" "%~dp0update-policy-backup.reg" /y >nul
reg delete "%KEY%" /v WUServer /f >nul || set "RC=1"
reg delete "%KEY%" /v WUStatusServer /f >nul 2>&1
reg delete "%KEY%\AU" /v UseWUServer /f >nul 2>&1
net stop wuauserv /y >nul 2>&1
net start wuauserv >nul 2>&1
:verify
reg query "%KEY%" /v WUServer >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows Update asks Microsoft's servers again.
if "%RC%"=="1" echo  FAIL: the policy could not be removed.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
