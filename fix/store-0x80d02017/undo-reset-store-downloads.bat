@echo off
setlocal
title Undo: Store error 0x80D02017
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix clears a download cache and restarts a service.
rem  Windows fills the cache again by itself, and there is no
rem  setting to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only cleared a download cache and restarted a service. There is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0
