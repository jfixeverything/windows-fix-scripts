@echo off
setlocal
title Fix: New apps popup
rem ------------------------------------------------------------------
rem  Stops the notification "You have new apps that can open
rem  this type of file".
rem  This script:
rem    1. notes the old value in new-apps-popup-backup.txt next
rem       to this file
rem    2. sets the policy NoNewAppAlert = 1
rem  Your default apps are not changed. To pick another app for
rem  a file, right-click it and choose Open with.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v NoNewAppAlert 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  "You have new apps that can open this type of file":
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch the notification off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0new-apps-popup-backup.txt" (>"%~dp0new-apps-popup-backup.txt" echo %OLD%)
reg add "%KEY%" /v NoNewAppAlert /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the notification is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
