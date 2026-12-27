@echo off
setlocal
title Fix: Edge in background
rem ------------------------------------------------------------------
rem  Stops Microsoft Edge starting together with Windows and
rem  staying in the background after its window is closed.
rem  This script:
rem    1. notes the two old values in edge-background-backup.txt
rem       next to this file
rem    2. sets the Edge policies StartupBoostEnabled = 0 and
rem       BackgroundModeEnabled = 0
rem  Edge itself works as before; it only opens a little slower.
rem  Because these are policies, Edge then shows "Managed by
rem  your organization" in its menu. That is these two
rem  settings; undo.bat removes them again.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Edge"
set "O1=ABSENT"
set "O2=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v StartupBoostEnabled 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v BackgroundModeEnabled 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
echo.
echo  Edge starting with Windows and staying in the background:
if "%O1%%O2%"=="0x00x0" (echo    Switched off) else (echo    Allowed)
echo.
echo  This script will switch both off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0edge-background-backup.txt" (>"%~dp0edge-background-backup.txt" echo %O1% %O2%)
reg add "%KEY%" /v StartupBoostEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg add "%KEY%" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Edge no longer starts with Windows or stays in the background.
if not "%RC%"=="0" echo  FAIL: a setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
