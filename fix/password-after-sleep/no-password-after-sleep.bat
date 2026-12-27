@echo off
setlocal
title Fix: Password after sleep
rem ------------------------------------------------------------------
rem  Stops Windows asking for your password every time the PC
rem  wakes from sleep.
rem  WARNING: this lowers security. Anyone who wakes the PC
rem  gets straight to your desktop. Use it only on a PC that
rem  stays at home. Not on a laptop you carry around, and not
rem  on a shared or office PC.
rem  This script:
rem    1. notes the two old values in wake-password-backup.txt
rem       next to this file
rem    2. sets the policy "require a password on wakeup" to 0,
rem       plugged in and on battery
rem  The password at sign-in after a restart is not changed.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51"
set "O1=ABSENT"
set "O2=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ACSettingIndex 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DCSettingIndex 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
echo.
echo  Password after sleep:
if "%O1%%O2%"=="0x00x0" (echo    Not asked) else (echo    Asked)
echo.
echo  This script will switch it off.
echo  WARNING: anyone who wakes this PC then reaches your desktop.
echo  Close this window now if the PC is a laptop you carry, or shared.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0wake-password-backup.txt" (>"%~dp0wake-password-backup.txt" echo %O1% %O2%)
reg add "%KEY%" /v ACSettingIndex /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg add "%KEY%" /v DCSettingIndex /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows no longer asks for the password after sleep.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
