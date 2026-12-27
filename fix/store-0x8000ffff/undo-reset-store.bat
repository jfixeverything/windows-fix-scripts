@echo off
setlocal
title Undo: Store error 0x8000FFFF
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix empties the Store cache and registers the Store app
rem  again. The Store rebuilds its cache by itself, and there is
rem  no setting to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only emptied the Store cache and registered the Store app again. There is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0
