@echo off
setlocal
title Fix: Error 0x800B0109
rem ------------------------------------------------------------------
rem  Fixes error 0x800B0109, "A certificate chain processed, but
rem  terminated in a root certificate which is not trusted", in
rem  Windows Update and when you install signed programs.
rem  Windows keeps a list of trusted root certificates and fetches
rem  missing ones from Microsoft by itself. A policy, set by some
rem  "privacy" tools, can switch that off. Then newer certificates
rem  are never trusted.
rem  This script:
rem    1. saves the policy key to root-cert-policy-backup.reg next
rem       to this file, so undo.bat can put it back
rem    2. removes the value DisableRootAutoUpdate
rem  It makes the PC safer, not less safe.
rem  Do not run it on a PC managed by your company.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\SystemCertificates\AuthRoot"
echo.
echo  Policy that stops Windows fetching root certificates:
reg query "%KEY%" /v DisableRootAutoUpdate 2>nul | find "REG_"
if errorlevel 1 echo    (not set)
echo.
echo  This script will save the policy key to a backup file and remove that value.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" /v DisableRootAutoUpdate >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0root-cert-policy-backup.reg" reg export "%KEY%" "%~dp0root-cert-policy-backup.reg" /y >nul
reg delete "%KEY%" /v DisableRootAutoUpdate /f >nul || set "RC=1"
:verify
reg query "%KEY%" /v DisableRootAutoUpdate >nul 2>&1 && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows fetches root certificates by itself again.
if "%RC%"=="1" echo  FAIL: the policy could not be removed.
echo  Now restart the PC, then try the update or the installer again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
