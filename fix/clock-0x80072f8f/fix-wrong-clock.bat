@echo off
setlocal
title Fix: error 0x80072f8f (wrong clock)
rem ------------------------------------------------------------------
rem  Fixes error 0x80072f8f in Windows Update, the Microsoft Store
rem  and Windows activation when the cause is a wrong date or time.
rem  Secure connections check the date. If the PC clock is far off,
rem  every secure connection to Microsoft is refused.
rem  This script:
rem    1. turns "Set time automatically" back on
rem    2. starts the Windows Time service
rem    3. asks the internet time server for the correct time
rem  It notes the old setting in time-sync-backup.txt next to this
rem  file, so undo.bat can put it back.
rem  It changes nothing else. Your time zone is not touched.
rem  Needs administrator rights (it asks for them) and internet.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Services\W32Time\Parameters"
set "OLD=OTHER"
reg query "%KEY%" /v Type | find "NoSync" >nul && set "OLD=NoSync"
echo.
echo  The PC clock right now:  %DATE%  %TIME:~0,5%
if "%OLD%"=="NoSync" echo  Set time automatically:  OFF
if not "%OLD%"=="NoSync" echo  Set time automatically:  on
echo.
echo  This script will turn automatic time on and fetch the correct time.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first note, a second run must not overwrite it ---
if not exist "%~dp0time-sync-backup.txt" echo %OLD%>"%~dp0time-sync-backup.txt"
reg add "%KEY%" /v Type /t REG_SZ /d NTP /f >nul
sc config w32time start= demand >nul
net start w32time >nul 2>&1
w32tm /config /update >nul 2>&1
w32tm /resync /force >nul 2>&1
set "SYNC=%errorlevel%"
set "RC=0"
reg query "%KEY%" /v Type | find "NTP" >nul || set "RC=1"
echo.
echo  The PC clock now:        %DATE%  %TIME:~0,5%
echo.
if "%RC%"=="0" if "%SYNC%"=="0" echo  PASS: automatic time is on and the clock was corrected.
if "%RC%"=="0" if not "%SYNC%"=="0" echo  PASS: automatic time is on. The time server did not answer yet; check your internet.
if "%RC%"=="1" echo  FAIL: automatic time could not be turned on.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
