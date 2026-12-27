@echo off
setlocal
title Undo: Windows Update 0x80070070
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix deletes temporary files and old update downloads.
rem  Deleted temporary files cannot be brought back, and Windows
rem  does not need them: it downloads updates again by itself.
rem  This file only tells you so.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only deleted temporary files. Windows downloads updates again by itself.
echo.
if "%AUTO%"=="0" pause
exit /b 0
