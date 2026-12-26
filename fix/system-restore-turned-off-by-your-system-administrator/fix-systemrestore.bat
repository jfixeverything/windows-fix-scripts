@echo off
setlocal
title Fix: System Restore is disabled by your system administrator
rem ------------------------------------------------------------------
rem  Removes the two policy values (DisableSR, DisableConfig) that
rem  switch System Restore off. A backup of the key is saved next to
rem  this file. It does not turn protection on for a drive: you choose
rem  that yourself afterwards.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-systemrestore-log.txt"
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "System Restore is disabled by your system administrator"
echo.
echo  This script will:
echo    1. Save a backup of the System Restore policy key next to this file
echo    2. Remove the DisableSR and DisableConfig policy values
echo.
echo  It does not switch protection on for your drive. Do that afterwards
echo  in System Protection if you want restore points.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"

reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto notset
rem --- For undo.bat: on a second run both values are already gone, so keep the first backup ---
reg query "%KEY%" /v DisableSR >nul 2>&1 || reg query "%KEY%" /v DisableConfig >nul 2>&1 || if exist "%~dp0systemrestore-policy-backup.reg" goto backupkept
reg export "%KEY%" "%~dp0systemrestore-policy-backup.reg" /y >nul
:backupkept
echo  Backup saved: systemrestore-policy-backup.reg
reg delete "%KEY%" /v DisableSR /f >> "%LOG%" 2>&1
reg delete "%KEY%" /v DisableConfig /f >> "%LOG%" 2>&1
echo  Removed the policy values.
goto verify
:notset
echo  The policy key does not exist. Nothing to remove.

:verify
set "RESULT=PASS"
reg query "%KEY%" /v DisableSR >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
reg query "%KEY%" /v DisableConfig >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: System Restore is no longer blocked by policy.
if "%RESULT%"=="FAIL" echo  FAIL: a value is still there. See fix-systemrestore-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
