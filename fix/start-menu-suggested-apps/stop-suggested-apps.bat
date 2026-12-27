@echo off
setlocal
title Fix: Suggested apps
rem ------------------------------------------------------------------
rem  Stops Windows installing suggested apps by itself and
rem  showing "Suggested" entries in the Start menu.
rem  This script:
rem    1. notes the three old values in suggested-apps-backup.txt
rem       next to this file
rem    2. sets, for your user account, to 0:
rem         SilentInstalledAppsEnabled
rem         SystemPaneSuggestionsEnabled
rem         SubscribedContent-338388Enabled
rem  Apps that are already installed stay; uninstall them with a
rem  right-click in the Start menu.
rem  Run it while signed in as the user who sees the suggestions.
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
set "O3=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SilentInstalledAppsEnabled 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SystemPaneSuggestionsEnabled 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SubscribedContent-338388Enabled 2^>nul ^| find "REG_DWORD"') do set "O3=%%A"
echo.
echo  Suggested apps for this account:
if "%O1%%O2%%O3%"=="0x00x00x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch them off.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0suggested-apps-backup.txt" (>"%~dp0suggested-apps-backup.txt" echo %O1% %O2% %O3%)
set "RC=0"
reg add "%KEY%" /v SilentInstalledAppsEnabled /t REG_DWORD /d 0 /f >nul || set "RC=1"
reg add "%KEY%" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0 /f >nul || set "RC=1"
reg add "%KEY%" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows no longer installs or suggests apps in Start.
if not "%RC%"=="0" echo  FAIL: a setting could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
