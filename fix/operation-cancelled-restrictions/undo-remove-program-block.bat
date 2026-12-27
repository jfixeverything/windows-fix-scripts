@echo off
setlocal
title Undo: Restrictions in effect
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the policy and its list back as they were before the
rem  fix. It imports the file the fix saved next to itself:
rem  program-block-backup.reg.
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
set "BAK=%~dp0program-block-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the block list back as it was before the fix.
echo.
if "%AUTO%"=="0" pause
reg import "%BAK%" >nul 2>&1
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the policy is back as before the fix.
if not "%RC%"=="0" echo  FAIL: the backup could not be imported.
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
