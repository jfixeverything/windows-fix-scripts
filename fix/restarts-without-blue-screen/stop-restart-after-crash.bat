@echo off
setlocal
title Fix: Restart, no blue screen
rem ------------------------------------------------------------------
rem  For a PC that restarts by itself with no error message.
rem  After a system crash, Windows shows a blue screen with a
rem  stop code, and by default restarts at once. On a fast PC
rem  you never get to read it.
rem  This script:
rem    1. notes the old value in auto-restart-backup.txt next to
rem       this file
rem    2. sets AutoReboot = 0: after a crash, the blue screen
rem       stays until you switch the PC off yourself
rem  It does not stop the crashes. It lets you read the stop
rem  code, which tells you what to repair.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\CrashControl"
set "OLD=0x1"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v AutoReboot 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Restart automatically after a crash:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off, so the blue screen stays readable.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0auto-restart-backup.txt" echo %OLD%>"%~dp0auto-restart-backup.txt"
reg add "%KEY%" /v AutoReboot /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: after the next crash, the blue screen stays on screen.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Write down the stop code when it appears, then hold the power button to switch off.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
