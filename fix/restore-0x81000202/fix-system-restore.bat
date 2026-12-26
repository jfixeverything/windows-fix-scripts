@echo off
setlocal
title Fix: System Restore 0x81000202
rem ------------------------------------------------------------------
rem  Fixes "The Volume Shadow Copy service used by System Restore
rem  is not working (0x81000202)" on the System Protection tab.
rem  The same disabled service is the usual cause of 0x80042302
rem  when a restore or a system image backup runs.
rem  This script sets the Volume Shadow Copy service (VSS) back to
rem  Manual, which is the Windows default, and checks that it starts.
rem  It notes the old setting in vss-start-backup.txt next to this
rem  file, so undo.bat can put it back.
rem  It changes nothing else. No restore point is created or deleted.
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
sc qc VSS | find "DISABLED" >nul && set "OLD=DISABLED"
echo.
echo  Volume Shadow Copy service right now:
for /f "tokens=2 delims=:" %%A in ('sc qc VSS ^| find "START_TYPE"') do echo    Startup type :%%A
echo.
echo  This script will set it to Manual (the default) and test it.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first note, a second run must not overwrite it ---
if not exist "%~dp0vss-start-backup.txt" echo %OLD%>"%~dp0vss-start-backup.txt"
sc config VSS start= demand >nul
net start VSS >nul 2>&1
set "RC=0"
sc qc VSS | find "DISABLED" >nul && set "RC=1"
sc query VSS | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Volume Shadow Copy is back to Manual and it starts.
if "%RC%"=="1" echo  FAIL: the service is still disabled or does not start.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
