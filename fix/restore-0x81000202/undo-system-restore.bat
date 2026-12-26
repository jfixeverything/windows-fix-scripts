@echo off
setlocal
title Undo: System Restore 0x81000202
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the Volume Shadow Copy service (VSS) back to Disabled, the
rem  way it was before the fix, so System Restore fails again like
rem  before. It reads the note the fix saved next to itself:
rem  vss-start-backup.txt. Changes nothing else.
rem  If that file is not there, or the service was not disabled
rem  before the fix, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0vss-start-backup.txt"
if not exist "%BAK%" goto nobackup
type "%BAK%" | find "DISABLED" >nul || goto notdisabled
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Undo for the fix: System Restore 0x81000202
echo.
echo  This script will stop the Volume Shadow Copy service and set it
echo  to Disabled again, like before the fix.
echo.
if "%AUTO%"=="0" pause
net stop VSS >nul 2>&1
sc config VSS start= disabled >nul
set "RC=1"
sc qc VSS | find "DISABLED" >nul && set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: Volume Shadow Copy is Disabled again, as it was before the fix.
if "%RC%"=="1" echo  FAIL: the service could not be set back. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: vss-start-backup.txt was not found next to this file.
echo  The fix was not run from this folder.
goto nothingend
:notdisabled
echo.
echo  NOTHING TO UNDO: the service was not disabled before the fix,
echo  so the fix did not change its setting.
:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
