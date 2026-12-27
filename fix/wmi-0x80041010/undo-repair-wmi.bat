@echo off
setlocal
title Undo: WMI error 0x80041010
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix checks and repairs the WMI repository. A repair
rem  cannot be undone, and there is no setting to put back.
rem  This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only checked and repaired the WMI repository. A repair has no undo.
echo.
if "%AUTO%"=="0" pause
exit /b 0
