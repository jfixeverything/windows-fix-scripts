@echo off
setlocal
title Undo: New user account
rem ------------------------------------------------------------------
rem  UNDO-KIND: cannot-undo
rem  fix.bat created a new user account. This file does not remove it,
rem  because removing an account also deletes the files of that person,
rem  and a script must never do that for you. This file changes nothing.
rem  It only explains how to remove the account yourself in Settings,
rem  if you are sure you do not need it.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: New user account
echo.
echo  The fix created a new user account on this PC. This file does not
echo  remove that account. Removing an account also deletes the documents,
echo  pictures and settings of that person, so you must decide that yourself.
echo.
echo  To remove the account by hand:
echo    1. Sign in with a different account that is an administrator.
echo    2. Open Settings, Accounts, Other users.
echo       (Windows 10: Settings, Accounts, Family and other users.)
echo    3. Click the account, then Remove.
echo    4. Windows warns that the files of that account are deleted too.
echo       Copy anything you want to keep first, then confirm.
echo.
echo  If you only want the account to stop being an administrator: in the
echo  same place, click the account, Change account type, Standard User.
echo.
echo  The fix changed nothing else on the PC.
echo.
echo  NOTHING TO UNDO: the account is not removed automatically. This file changed nothing.
echo.
if "%AUTO%"=="0" pause
exit /b 0
