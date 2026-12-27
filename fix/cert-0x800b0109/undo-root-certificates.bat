@echo off
setlocal
title Undo: Error 0x800B0109
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the root certificate policy back from the copy the fix
rem  saved next to itself: root-cert-policy-backup.reg.
rem  WARNING: that stops Windows fetching root certificates again.
rem  If the backup file is not there, it changes nothing.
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
set "BAK=%~dp0root-cert-policy-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the saved root certificate policy back.
echo  WARNING: that stops Windows fetching root certificates again.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the policy is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the policy could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: root-cert-policy-backup.reg was not found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
