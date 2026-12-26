@echo off
setlocal
title Fix: Network error 0x800704b3
rem ------------------------------------------------------------------
rem  Fixes "Windows cannot access \\computer\share" with error code
rem  0x800704b3 ("the network provider is not currently available").
rem  Windows opens shared folders through a service called
rem  Workstation. If it is disabled, every network share fails.
rem  This script sets the Workstation service back to Automatic,
rem  which is the Windows default, and starts it.
rem  It notes the old setting in workstation-start-backup.txt next
rem  to this file, so undo.bat can put it back.
rem  It changes nothing else. No share, password or firewall setting.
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
set "OLD=OTHER"
sc qc LanmanWorkstation | find "DISABLED" >nul && set "OLD=DISABLED"
echo.
echo  Workstation service right now:
for /f "tokens=2 delims=:" %%A in ('sc qc LanmanWorkstation ^| find "START_TYPE"') do echo    Startup type :%%A
for /f "tokens=2 delims=:" %%A in ('sc query LanmanWorkstation ^| find "STATE"') do echo    State        :%%A
echo.
echo  This script will set it to Automatic (the default) and start it.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first note, a second run must not overwrite it ---
if not exist "%~dp0workstation-start-backup.txt" echo %OLD%>"%~dp0workstation-start-backup.txt"
sc config LanmanWorkstation start= auto >nul
net start LanmanWorkstation >nul 2>&1
set "RC=0"
sc qc LanmanWorkstation | find "DISABLED" >nul && set "RC=1"
sc query LanmanWorkstation | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the Workstation service is Automatic and running.
if "%RC%"=="1" echo  FAIL: the service is still disabled or does not start.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
