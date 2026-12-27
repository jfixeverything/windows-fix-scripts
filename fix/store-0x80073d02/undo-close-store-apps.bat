@echo off
setlocal
title Undo: Store error 0x80073D02
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix only ends Store apps that are running. Open them
rem  again from the Start menu. There is no setting to put back.
rem  This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only ended running Store apps. Open them again from the Start menu.
echo.
if "%AUTO%"=="0" pause
exit /b 0
