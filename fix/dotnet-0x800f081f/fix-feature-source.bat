@echo off
setlocal
title Fix: Error 0x800F081F
rem ------------------------------------------------------------------
rem  Fixes error 0x800F081F, "the source files could not be found",
rem  when you install .NET Framework 3.5 or another Windows feature.
rem  A common cause is a leftover policy that tells Windows to look
rem  for the files in a folder that no longer exists, and not to use
rem  Windows Update. This script:
rem    1. saves that policy to servicing-policy-backup.reg next to
rem       this file, so undo.bat can put it back
rem    2. removes the policy, so Windows downloads the files from
rem       Windows Update again
rem  It does not install anything itself.
rem  Do not run it on a work PC managed by your company.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing"
echo.
echo  Servicing policy right now:
reg query "%KEY%" 2>nul | find "REG_"
if errorlevel 1 echo    (none)
echo.
echo  This script will save it to a backup file and remove it.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0servicing-policy-backup.reg" reg export "%KEY%" "%~dp0servicing-policy-backup.reg" /y >nul
reg delete "%KEY%" /f >nul || set "RC=1"
:verify
reg query "%KEY%" /v LocalSourcePath >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows will get feature files from Windows Update again.
if "%RC%"=="1" echo  FAIL: the policy could not be removed.
echo  Now install the feature again. The PC must be online.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
