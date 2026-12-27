@echo off
setlocal
title Fix: Stuck in Safe Mode
rem ------------------------------------------------------------------
rem  Fixes a PC that starts in Safe Mode on every boot.
rem  The switch "safeboot" is stored in the boot configuration
rem  (msconfig sets it with the box "Safe boot"). It stays until
rem  it is removed.
rem  This script:
rem    1. notes the current switch in safe-boot-backup.txt next
rem       to this file
rem    2. removes the switch from the boot configuration
rem  It works from inside Safe Mode too. Restart the PC
rem  afterwards: Windows starts normally again.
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
set "OLD="
for /f "tokens=2" %%A in ('bcdedit /enum {current} ^| findstr /i /b "safeboot"') do set "OLD=%%A"
echo.
echo  Safe-boot switch in the boot configuration:
if defined OLD (echo    SET: %OLD%) else (echo    not set)
echo.
echo  This script will remove it, so that Windows starts normally again.
echo.
if "%AUTO%"=="0" pause
if defined OLD if not exist "%~dp0safe-boot-backup.txt" echo %OLD%>"%~dp0safe-boot-backup.txt"
if defined OLD bcdedit /deletevalue {current} safeboot >nul
set "RC=0"
bcdedit /enum {current} | findstr /i /b "safeboot" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the safe-boot switch is gone.
if "%RC%"=="1" echo  FAIL: the switch could not be removed.
echo  Now restart the PC. Windows starts normally.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
