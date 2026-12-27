@echo off
setlocal
title Undo: Upgrade error 0xC1900107
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix deletes leftover setup files of a failed upgrade.
rem  Windows downloads them again when it needs them, so there is
rem  nothing to put back. This file changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only deleted leftover setup files. Windows downloads them again when needed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
