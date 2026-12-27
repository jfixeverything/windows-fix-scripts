@echo off
setlocal
title Fix: Restrictions in effect
rem ------------------------------------------------------------------
rem  Fixes "This operation has been cancelled due to
rem  restrictions in effect on this computer" when you start a
rem  program.
rem  The policy DisallowRun holds a list of blocked programs.
rem  This script:
rem    1. saves the policy key to program-block-backup.reg next
rem       to this file
rem    2. removes the value DisallowRun and the list of blocked
rem       programs, for your user account
rem  Sign out and in again (or restart) for it to take effect.
rem  On a company or school PC, the block may be there on
rem  purpose: ask the administrator there instead.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DisallowRun 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Policy DisallowRun (list of blocked programs):
if "%OLD%"=="ABSENT" (echo    Not set) else (echo    SET. Blocked programs:)
if not "%OLD%"=="ABSENT" reg query "%KEY%\DisallowRun" 2>nul | find "REG_SZ"
echo.
echo  This script will remove the policy and the list.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0program-block-backup.reg" reg export "%KEY%" "%~dp0program-block-backup.reg" /y >nul 2>&1
reg delete "%KEY%" /v DisallowRun /f >nul 2>&1
reg delete "%KEY%\DisallowRun" /f >nul 2>&1
set "RC=0"
reg query "%KEY%" /v DisallowRun >nul 2>&1 && set "RC=1"
reg query "%KEY%\DisallowRun" >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the block list is gone.
if not "%RC%"=="0" echo  FAIL: the policy could not be removed.
echo  Sign out and in again, or restart.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
