@echo off
setlocal
title Fix: Win+L not working
rem ------------------------------------------------------------------
rem  Fixes Windows + L not locking the PC, and Lock missing
rem  from the Ctrl+Alt+Del screen.
rem  The policy DisableLockWorkstation switches locking off.
rem  This script:
rem    1. notes the old value in lock-policy-backup.txt next to
rem       this file
rem    2. removes the value DisableLockWorkstation for your
rem       user account
rem  Locking works again at once.
rem  Run it while signed in as the user who has the problem.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DisableLockWorkstation 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy DisableLockWorkstation (blocks Windows + L):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET: %OLD%)
echo.
echo  This script will remove it, so that the PC can be locked again.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0lock-policy-backup.txt" (>"%~dp0lock-policy-backup.txt" echo %OLD%)
reg delete "%KEY%" /v DisableLockWorkstation /f >nul 2>&1
reg query "%KEY%" /v DisableLockWorkstation >nul 2>&1
if errorlevel 1 (set "RC=0") else (set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: the policy is gone. Windows + L locks the PC again.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
