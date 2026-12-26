@echo off
setlocal
title Undo: Shutdown timer
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Cancels the shutdown or restart timer that "Shutdown timer"
rem  started, so this PC stays on. That timer is the only thing that
rem  file sets, so there is nothing else to put back.
rem  Windows has one timer only: a timer that another program set is
rem  cancelled too. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo for: Shutdown timer
echo.
echo  This script will cancel the shutdown or restart timer that is
echo  running on this PC. It changes nothing else.
echo.
if "%AUTO%"=="0" pause

rem --- /a = abort the timer ---
shutdown /a >nul 2>&1
if errorlevel 1 goto nothing
echo.
echo  PASS: the timer is cancelled. This PC will stay on.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:nothing
echo.
echo  NOTHING TO UNDO: no timer was running. This PC will stay on.
echo.
if "%AUTO%"=="0" pause
exit /b 0
