@echo off
setlocal
title Fix: Some settings are managed by your organization
rem ------------------------------------------------------------------
rem  Removes Windows Update policy settings from a PC that is NOT
rem  managed by a company, so that the message
rem  "*Some settings are managed by your organization" goes away and
rem  automatic updates work normally again.
rem  A backup of the policy key is saved next to this file.
rem  Do NOT run this on a PC that your employer or school manages.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-wu-policy-log.txt"
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: Windows Update - "Some settings are managed by your organization"
echo.
echo  Windows Update policy settings on this PC:
reg query "%KEY%" /s 2>nul | findstr /i "REG_"
if errorlevel 1 echo    (none)
echo.
echo  This script will:
echo    1. Save a backup of the Windows Update policy key next to this file
echo    2. Delete the policy key
echo    3. Restart the Windows Update service
echo.
echo  Do NOT run this on a PC that your employer or school manages.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"

reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto verify
reg export "%KEY%" "%~dp0windowsupdate-policy-backup.reg" /y >nul
echo  Backup saved: windowsupdate-policy-backup.reg
reg delete "%KEY%" /f >> "%LOG%" 2>&1
echo  Deleted the Windows Update policy key.
net stop wuauserv /y >> "%LOG%" 2>&1
net start wuauserv >> "%LOG%" 2>&1

:verify
set "RESULT=PASS"
reg query "%KEY%" >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: no Windows Update policy is set. Close and reopen Settings.
if "%RESULT%"=="FAIL" echo  FAIL: the policy key is still there. See fix-wu-policy-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
