@echo off
setlocal
title Fix: Windows Update 0x8024002e
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x8024002e and 0x8024500c, which
rem  mean a policy forbids this PC to use Microsoft's update
rem  servers. "Stop updates" tools set such policies, and they
rem  stay behind when the tool is removed.
rem  This script:
rem    1. saves the Windows Update policy key to
rem       update-access-backup.reg next to this file
rem    2. removes the two blocking values:
rem         DisableWindowsUpdateAccess
rem         DoNotConnectToWindowsUpdateInternetLocations
rem    3. restarts the Windows Update service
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"
echo.
echo  Policies that block Windows Update:
reg query "%KEY%" 2>nul | findstr /i "DisableWindowsUpdateAccess DoNotConnectToWindowsUpdateInternetLocations"
if errorlevel 1 echo    (none)
echo.
echo  This script will save the policy key to a backup file and remove those values.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0update-access-backup.reg" reg export "%KEY%" "%~dp0update-access-backup.reg" /y >nul
reg delete "%KEY%" /v DisableWindowsUpdateAccess /f >nul 2>&1
reg delete "%KEY%" /v DoNotConnectToWindowsUpdateInternetLocations /f >nul 2>&1
net stop wuauserv /y >nul 2>&1
net start wuauserv >nul 2>&1
:verify
reg query "%KEY%" 2>nul | findstr /i "DisableWindowsUpdateAccess DoNotConnectToWindowsUpdateInternetLocations" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows Update is allowed to reach Microsoft again.
if "%RC%"=="1" echo  FAIL: a blocking policy could not be removed.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
