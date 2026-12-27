@echo off
setlocal
title Fix: Driver updates
rem ------------------------------------------------------------------
rem  Stops Windows Update delivering drivers, so that it no
rem  longer replaces the driver you installed yourself.
rem  This script:
rem    1. notes the old value in driver-updates-backup.txt next
rem       to this file
rem    2. sets the policy ExcludeWUDriversInQualityUpdate = 1
rem  Security and quality updates keep coming as before. From
rem  now on, you fetch new drivers yourself from the maker of
rem  the device. Because it is a policy, Windows Update then
rem  says that some settings are managed by your organization.
rem  That is this setting; undo.bat removes it again.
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
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ExcludeWUDriversInQualityUpdate 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Drivers through Windows Update:
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off. Other updates keep coming.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0driver-updates-backup.txt" (>"%~dp0driver-updates-backup.txt" echo %OLD%)
reg add "%KEY%" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows Update no longer delivers drivers.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
