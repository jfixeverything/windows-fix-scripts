@echo off
setlocal
title Fix: Mouse acceleration
rem ------------------------------------------------------------------
rem  Turns off mouse acceleration ("Enhance pointer precision"),
rem  so that the pointer moves the same distance however fast
rem  you move the mouse.
rem  This script:
rem    1. notes the three old values in mouse-backup.txt next to
rem       this file
rem    2. sets MouseSpeed, MouseThreshold1 and MouseThreshold2
rem       to 0 for your user account
rem  Sign out and in again (or restart) for it to take effect.
rem  The pointer speed slider is not changed.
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
set "KEY=HKCU\Control Panel\Mouse"
set "O1=ABSENT"
set "O2=ABSENT"
set "O3=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v MouseSpeed 2^>nul ^| find "REG_SZ"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v MouseThreshold1 2^>nul ^| find "REG_SZ"') do set "O2=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v MouseThreshold2 2^>nul ^| find "REG_SZ"') do set "O3=%%A"
echo.
echo  Mouse acceleration (Enhance pointer precision):
if "%O1%%O2%%O3%"=="000" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0mouse-backup.txt" (>"%~dp0mouse-backup.txt" echo %O1% %O2% %O3%)
set "RC=0"
reg add "%KEY%" /v MouseSpeed /t REG_SZ /d 0 /f >nul || set "RC=1"
reg add "%KEY%" /v MouseThreshold1 /t REG_SZ /d 0 /f >nul || set "RC=1"
reg add "%KEY%" /v MouseThreshold2 /t REG_SZ /d 0 /f >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: mouse acceleration is switched off.
if not "%RC%"=="0" echo  FAIL: a setting could not be changed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
