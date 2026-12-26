@echo off
setlocal
title Undo: Force close
rem ------------------------------------------------------------------
rem  UNDO-KIND: cannot-undo
rem  fix.bat closed a program by force. That cannot be undone: the
rem  program does not come back by itself, and work that was not saved
rem  in it is lost. This file changes nothing. It only explains what
rem  you can do: start the program again, and look for a recovered copy
rem  of your document if the program offers one.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: Force close
echo.
echo  The fix closed a program by force. This cannot be put back:
echo    - The program stays closed until you start it again.
echo    - Work that was not saved in that program is lost.
echo.
echo  What you can do by hand:
echo    1. Start the program again from the Start menu.
echo    2. Many programs (Word, Excel, browsers) offer to bring back your
echo       documents or tabs when you start them after a forced close.
echo       Say yes when they ask.
echo.
echo  The fix changed no setting on the PC and saved no file.
echo.
echo  NOTHING TO UNDO: a forced close cannot be reversed. This file changed nothing.
echo.
if "%AUTO%"=="0" pause
exit /b 0
