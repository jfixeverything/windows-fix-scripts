@echo off
setlocal
title Undo: Clean temporary files
rem ------------------------------------------------------------------
rem  UNDO-KIND: cannot-undo
rem  "Clean temporary files" deletes files, and deleted files cannot
rem  be put back: they do not go to the Recycle Bin. The same is true
rem  for a Recycle Bin that was emptied. So this file changes nothing.
rem  It only explains what was deleted and what you can do if you
rem  miss something. No settings were changed, so none need undoing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

echo.
echo  Undo for: Clean temporary files
echo.
echo  This cannot be undone, and this file changes nothing on your PC.
echo.
echo  What "Clean temporary files" did:
echo    - It deleted files older than one day from your Temp folder and
echo      from the Windows Temp folder. These are leftovers that programs
echo      make again when they need them. They did not go to the Recycle Bin.
echo    - Only if you answered Y to the second question: it emptied the
echo      Recycle Bin.
echo    - It changed no settings.
echo.
echo  If you miss something:
echo    - A program complains after the cleaning: close it and start it
echo      again, or restart the PC. It makes its temporary files again.
echo    - A file from the Recycle Bin: get it back from your own backup,
echo      from File History, or from OneDrive (its own recycle bin on the
echo      website keeps deleted files for some time).
echo.
echo  NOTHING TO UNDO: deleted files cannot be put back by a script.
echo.
if "%AUTO%"=="0" pause
exit /b 0
