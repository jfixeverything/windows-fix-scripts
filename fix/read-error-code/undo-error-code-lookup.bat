@echo off
setlocal
title Undo: Windows error code lookup
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The lookup tool only reads Windows' built-in error table. It
rem  changes no setting, so there is nothing to put back.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
echo.
echo  NOTHING TO UNDO: the lookup tool does not change anything on this PC.
echo.
if /i not "%~1"=="/auto" pause
exit /b 0
