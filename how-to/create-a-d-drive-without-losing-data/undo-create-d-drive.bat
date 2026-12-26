@echo off
setlocal
title Undo: Create a D: drive
rem ------------------------------------------------------------------
rem  UNDO-KIND: cannot-undo
rem  This file changes nothing. The how-to made C: smaller and made a
rem  new drive D: in the freed space. Putting that back means deleting
rem  drive D:, and that deletes every file on it. A script must not do
rem  that for you. This file shows the steps to do it by hand in Disk
rem  Management, after you have copied your files off D:.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: Create a D: drive
echo.
echo  This file changes nothing on your PC.
echo.
echo  The how-to made C: smaller and made a new drive D: in the freed
echo  space. Putting that back means deleting drive D:, and that deletes
echo  every file on it. A script must not do that for you, so this one
echo  does not.
echo.
echo  To put it back by hand:
echo    1. Copy everything you want to keep from D: to another place.
echo    2. Right-click the Start button and choose Disk Management.
echo    3. Right-click the D: part (named Data), choose Delete Volume,
echo       and answer Yes. Everything on D: is gone after this step.
echo    4. Right-click the C: part, choose Extend Volume, then Next,
echo       Next, Finish. C: gets its old size back.
echo.
echo  If you gave your DVD drive another letter before the how-to, you
echo  can give it the letter D again in the same window: right-click it,
echo  Change Drive Letter and Paths.
echo.
echo  NOTHING TO UNDO: this file cannot remove drive D: safely, so it changed nothing. Use the steps above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0
