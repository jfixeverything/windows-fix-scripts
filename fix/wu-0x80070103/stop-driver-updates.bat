@echo off
setlocal
title Fix: Windows Update 0x80070103
rem ------------------------------------------------------------------
rem  Stops Windows Update error 0x80070103, where a driver update
rem  fails again and again.
rem  The code means: this driver, or a newer one, is already
rem  installed. Nothing is broken, but Windows keeps offering it.
rem  This script tells Windows Update to stop offering drivers:
rem    1. notes the old setting in driver-updates-backup.txt next
rem       to this file
rem    2. sets the policy value ExcludeWUDriversInQualityUpdate
rem       to 1
rem  Security and quality updates keep coming as before.
rem  After this, get newer drivers from the maker of your PC or
rem  device. undo.bat switches driver updates back on.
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
echo  Drivers through Windows Update right now:
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off. Other updates keep coming.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0driver-updates-backup.txt" echo %OLD%>"%~dp0driver-updates-backup.txt"
reg add "%KEY%" /v ExcludeWUDriversInQualityUpdate /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows Update no longer offers drivers.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
