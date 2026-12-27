@echo off
setlocal
title Undo: Defender 0x8050800C
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix downloads fresh Defender definitions. There is no
rem  setting to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only downloaded fresh Defender definitions. There is nothing to put back.
echo.
if "%AUTO%"=="0" pause
exit /b 0
