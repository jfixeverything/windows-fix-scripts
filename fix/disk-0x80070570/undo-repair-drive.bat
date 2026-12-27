@echo off
setlocal
title Undo: Drive error 0x80070570
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix runs the Windows disk check, which repairs the file
rem  system on the drive. A repair cannot be undone, and there is
rem  no setting to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only ran the Windows disk check. A repair has no undo.
echo.
if "%AUTO%"=="0" pause
exit /b 0
