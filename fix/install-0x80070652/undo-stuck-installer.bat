@echo off
setlocal
title Undo: Install error 0x80070652
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  The fix only ends stuck Windows Installer processes and stops
rem  the Windows Installer service, which Windows starts again by
rem  itself when needed. There is nothing to put back.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
goto nobackup

:nobackup
echo.
echo  NOTHING TO UNDO: the fix only ended stuck installer processes. Windows starts the installer service again by itself.
echo.
if "%AUTO%"=="0" pause
exit /b 0
