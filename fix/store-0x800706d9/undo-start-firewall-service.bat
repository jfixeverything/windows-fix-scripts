@echo off
setlocal
title Undo: Store error 0x800706D9
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix starts the two firewall services and sets them to
rem  start automatically, which is the Windows default. There is
rem  nothing to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only started the firewall services, which is the Windows default. There is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0
