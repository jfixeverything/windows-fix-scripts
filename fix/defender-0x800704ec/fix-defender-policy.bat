@echo off
setlocal
title Fix: Defender error 0x800704EC
rem ------------------------------------------------------------------
rem  Fixes error 0x800704EC, "This program is blocked by group
rem  policy", when you open or start Windows Defender.
rem  On a home PC the cause is a leftover policy in the registry,
rem  from an old antivirus, a tweak tool or malware.
rem  This script:
rem    1. saves the Defender policy key to
rem       defender-policy-backup.reg next to this file
rem    2. removes the value DisableAntiSpyware from it
rem  It changes nothing else, and it makes the PC safer, not less safe.
rem  Do not run it on a work PC managed by your company.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows Defender"
echo.
echo  Policy that switches Defender off:
reg query "%KEY%" /v DisableAntiSpyware 2>nul | find "REG_"
if errorlevel 1 echo    (not set)
echo.
echo  This script will save the policy key to a backup file and remove that value.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" /v DisableAntiSpyware >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0defender-policy-backup.reg" reg export "%KEY%" "%~dp0defender-policy-backup.reg" /y >nul
reg delete "%KEY%" /v DisableAntiSpyware /f >nul || set "RC=1"
:verify
reg query "%KEY%" /v DisableAntiSpyware >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the policy is gone. Windows Defender is allowed to run again.
if "%RC%"=="1" echo  FAIL: the policy could not be removed.
echo  Now restart the PC, then open Windows Security.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
