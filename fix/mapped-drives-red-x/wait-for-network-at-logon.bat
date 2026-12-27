@echo off
setlocal
title Fix: Drives red X
rem ------------------------------------------------------------------
rem  Fixes mapped network drives that show a red X after every
rem  restart, with the message "Could not reconnect all network
rem  drives".
rem  Windows signs you in before the network is ready. The
rem  policy "Always wait for the network at computer startup
rem  and logon" makes it wait.
rem  This script:
rem    1. notes the old value in wait-for-network-backup.txt
rem       next to this file
rem    2. sets SyncForegroundPolicy = 1
rem  Signing in can take a few seconds longer afterwards.
rem  Restart the PC to see the effect.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Winlogon"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SyncForegroundPolicy 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  "Always wait for the network at computer startup and logon":
if "%OLD%"=="0x1" (echo    Switched on) else (echo    Switched off)
echo.
echo  This script will switch it on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0wait-for-network-backup.txt" echo %OLD%>"%~dp0wait-for-network-backup.txt"
reg add "%KEY%" /v SyncForegroundPolicy /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows now waits for the network before it signs you in.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now restart the PC and look at your mapped drives.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
