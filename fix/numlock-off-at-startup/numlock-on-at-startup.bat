@echo off
setlocal
title Fix: Num Lock at startup
rem ------------------------------------------------------------------
rem  Keeps Num Lock on when the PC starts, so that the number
rem  pad works at the sign-in screen.
rem  This script:
rem    1. notes the old value in numlock-backup.txt next to this
rem       file
rem    2. sets InitialKeyboardIndicators = 2 for the sign-in
rem       screen (HKEY_USERS\.DEFAULT)
rem  It works from the next restart on. If Num Lock is still off
rem  after that, see the two tips in the written guide: Fast
rem  Startup, and the Num Lock setting in the BIOS.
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
set "KEY=HKU\.DEFAULT\Control Panel\Keyboard"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v InitialKeyboardIndicators 2^>nul ^| find "REG_SZ"') do set "OLD=%%A"
echo.
echo  Num Lock at the sign-in screen:
if "%OLD%"=="2" (echo    Switched on) else (echo    Switched off)
echo.
echo  This script will switch it on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0numlock-backup.txt" (>"%~dp0numlock-backup.txt" echo %OLD%)
reg add "%KEY%" /v InitialKeyboardIndicators /t REG_SZ /d 2 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Num Lock is on at the sign-in screen from the next restart.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
