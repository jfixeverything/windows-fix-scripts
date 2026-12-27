@echo off
setlocal
title Undo: Suggested apps
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the three values back as they were before the fix.
rem  It reads the note the fix saved next to itself:
rem  suggested-apps-backup.txt.
rem  If that file is not there, it changes nothing.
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
set "BAK=%~dp0suggested-apps-backup.txt"
if not exist "%BAK%" goto nobackup
for /f "usebackq tokens=1-3" %%A in ("%BAK%") do (set "O1=%%A" & set "O2=%%B" & set "O3=%%C")
echo.
echo  This script will put the suggestion settings back as before the fix.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
if "%O1%"=="ABSENT" (reg delete "%KEY%" /v SilentInstalledAppsEnabled /f >nul 2>&1) else (reg add "%KEY%" /v SilentInstalledAppsEnabled /t REG_DWORD /d %O1% /f >nul || set "RC=1")
if "%O2%"=="ABSENT" (reg delete "%KEY%" /v SystemPaneSuggestionsEnabled /f >nul 2>&1) else (reg add "%KEY%" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d %O2% /f >nul || set "RC=1")
if "%O3%"=="ABSENT" (reg delete "%KEY%" /v SubscribedContent-338388Enabled /f >nul 2>&1) else (reg add "%KEY%" /v SubscribedContent-338388Enabled /t REG_DWORD /d %O3% /f >nul || set "RC=1")
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the settings are back as before the fix.
if not "%RC%"=="0" echo  FAIL: a value could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
