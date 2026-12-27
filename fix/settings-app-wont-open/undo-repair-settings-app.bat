@echo off
setlocal
title Undo: Settings will not open
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix registers the Settings app again. None of your
rem  settings is changed, so there is nothing to put back.
rem  This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only registered the Settings app again. There is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0
