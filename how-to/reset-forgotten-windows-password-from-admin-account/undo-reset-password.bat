@echo off
setlocal
title Undo: Reset a password
rem ------------------------------------------------------------------
rem  UNDO-KIND: cannot-undo
rem  A password that fix.bat replaced cannot be put back: Windows does
rem  not keep the old password anywhere it could be read from.
rem  This file changes nothing. It only explains what you can do:
rem  set another password by running fix.bat again, or let the owner
rem  of the account choose a new one after signing in.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: reset a password
echo.
echo  The old password cannot be put back. Windows does not keep it anywhere
echo  it could be read from, and fix.bat did not save it either.
echo.
echo  What you can do by hand:
echo    - Run fix.bat again and type a different password for that account.
echo    - Or sign in to that account with the new password, press
echo      Ctrl+Alt+Del and choose "Change a password".
echo.
echo  The account itself, its files and its settings were not changed by the fix.
echo.
echo  NOTHING TO UNDO: this file changed nothing on your PC.
echo.
if "%AUTO%"=="0" pause
exit /b 0
