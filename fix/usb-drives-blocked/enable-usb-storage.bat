@echo off
setlocal
title Fix: USB drive blocked
rem ------------------------------------------------------------------
rem  Fixes USB sticks and external disks that do not show up
rem  on this PC, while they work on other PCs.
rem  The Windows driver for USB storage (USBSTOR) is disabled.
rem  This script:
rem    1. notes the old value in usb-storage-backup.txt next to
rem       this file
rem    2. sets the USBSTOR value Start = 3 (start when a drive
rem       is plugged in)
rem  Then unplug the drive and plug it in again.
rem  On a company or school PC, USB storage may be blocked on
rem  purpose: ask the administrator there instead.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v Start 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  USB storage driver (USBSTOR):
if "%OLD%"=="0x4" (echo    DISABLED) else (echo    Enabled)
echo.
echo  This script will enable it, so that USB drives show up again.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0usb-storage-backup.txt" (>"%~dp0usb-storage-backup.txt" echo %OLD%)
reg add "%KEY%" /v Start /t REG_DWORD /d 3 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: USB storage is enabled.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Unplug the drive and plug it in again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
