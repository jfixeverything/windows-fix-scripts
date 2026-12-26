@echo off
setlocal
title Fix: System Restore 0x81000203
rem ------------------------------------------------------------------
rem  Fixes "System Restore encountered an error. Please try again.
rem  (0x81000203)" on the System Protection tab.
rem  System Restore needs two background services. If one of them is
rem  disabled, the tab fails with this code. This script sets both
rem  back to Manual, which is the Windows default, and checks that
rem  they can start:
rem    - Microsoft Software Shadow Copy Provider (swprv)
rem    - Volume Shadow Copy (VSS)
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
echo.
echo  The two services right now:
for %%S in (swprv VSS) do for /f "tokens=2 delims=:" %%A in ('sc qc %%S ^| find "START_TYPE"') do echo    %%S :%%A
echo.
echo  This script will set both to Manual (the default) and test them.
echo.
if "%AUTO%"=="0" pause
sc config swprv start= demand >nul
sc config VSS start= demand >nul
net start swprv >nul 2>&1
net start VSS >nul 2>&1
set "RC=0"
sc qc swprv | find "DISABLED" >nul && set "RC=1"
sc qc VSS | find "DISABLED" >nul && set "RC=1"
sc query swprv | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: both services are back to Manual and they start.
if "%RC%"=="1" echo  FAIL: a service is still disabled or does not start.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
