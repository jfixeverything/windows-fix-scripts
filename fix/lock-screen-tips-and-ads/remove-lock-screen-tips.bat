@echo off
setlocal
title Fix: Lock screen tips
rem ------------------------------------------------------------------
rem  Removes the "fun facts", tips and adverts that Windows
rem  shows on the lock screen.
rem  This script:
rem    1. notes the two old values in lock-screen-tips-backup.txt
rem       next to this file
rem    2. sets, for your user account, to 0:
rem         RotatingLockScreenOverlayEnabled
rem         SubscribedContent-338387Enabled
rem  Your lock screen picture is not changed.
rem  Run it while signed in as the user who sees the tips.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"
set "O1=ABSENT"
set "O2=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v RotatingLockScreenOverlayEnabled 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SubscribedContent-338387Enabled 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
echo.
echo  Tips and fun facts on the lock screen:
if "%O1%%O2%"=="0x00x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off. The picture is not changed.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0lock-screen-tips-backup.txt" (>"%~dp0lock-screen-tips-backup.txt" echo %O1% %O2%)
reg add "%KEY%" /v RotatingLockScreenOverlayEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg add "%KEY%" /v SubscribedContent-338387Enabled /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: tips and fun facts on the lock screen are switched off.
if not "%RC%"=="0" echo  FAIL: a setting could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
