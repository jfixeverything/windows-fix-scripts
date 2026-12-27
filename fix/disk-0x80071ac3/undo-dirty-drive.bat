@echo off
setlocal
title Undo: Disk error 0x80071AC3
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix runs the Windows disk check, which repairs the file
rem  system on the drive. A repair cannot be undone, and there is
rem  no setting to put back. This file only tells you so.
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
