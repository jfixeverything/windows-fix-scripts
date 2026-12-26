@echo off
setlocal
title Undo: Restart Explorer
rem ------------------------------------------------------------------
rem  UNDO-KIND: nothing-to-undo
rem  fix.bat only restarted Windows Explorer (the taskbar, the Start
rem  menu and the desktop). It changed no setting and left no file
rem  behind, so there is nothing to put back. This file changes nothing.
rem  Folder windows that were closed by the restart cannot be reopened
rem  by this file: open them again yourself.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo: Restart Explorer
echo.
echo  The fix only restarted Windows Explorer: the taskbar, the Start menu
echo  and the desktop icons. It changed no setting and saved no file.
echo.
echo  Folder windows that were open before the restart were closed. They
echo  cannot be reopened automatically. Open them again from File Explorer.
echo.
echo  If the taskbar is missing: press Ctrl+Shift+Esc, File, Run new task,
echo  type explorer and press Enter.
echo.
echo  NOTHING TO UNDO: the fix changed nothing that can be put back.
echo  This file changed nothing.
echo.
if "%AUTO%"=="0" pause
exit /b 0
