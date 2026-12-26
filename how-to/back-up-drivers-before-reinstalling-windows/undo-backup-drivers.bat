@echo off
setlocal
title Undo: Back up drivers
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Removes the driver copies that fix.bat put into the folder
rem  Drivers-backup on the desktop, and its note HOW-TO-RESTORE.txt.
rem  The folder itself is removed only if nothing else is left in it.
rem  The drivers installed in Windows are not touched, and a copy you
rem  made on a USB stick or another drive is not touched either.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

rem --- Same administrator prompt as fix.bat, so this file looks at the same desktop ---
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "DEST=%USERPROFILE%\Desktop\Drivers-backup"

echo.
echo  Undo: remove the driver backup that the fix made
echo  Folder: %DEST%
echo.
if not exist "%DEST%\" goto nofolder
if not exist "%DEST%\HOW-TO-RESTORE.txt" goto notmine

echo  This script will:
echo    1. Delete the driver copies in that folder (the subfolders that DISM made)
echo    2. Delete the note HOW-TO-RESTORE.txt
echo    3. Remove the folder, if nothing else is left in it
echo.
echo  The drivers installed in Windows stay as they are.
echo  If you still need this backup and have not copied it to a USB stick,
echo  close this window now.
echo.
if "%AUTO%"=="0" pause

for /d %%d in ("%DEST%\*.inf_*") do rd /s /q "%%d"
del /f /q "%DEST%\HOW-TO-RESTORE.txt" >nul 2>&1
rd "%DEST%" >nul 2>&1

rem --- Check: are the driver copies gone? ---
set "RESULT=PASS"
for /d %%d in ("%DEST%\*.inf_*") do set "RESULT=FAIL"
if exist "%DEST%\HOW-TO-RESTORE.txt" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the driver backup is removed from the desktop.
if "%RESULT%"=="PASS" if exist "%DEST%\" echo  The folder still holds other files, so it was left where it is.
if "%RESULT%"=="FAIL" echo  FAIL: some driver copies could not be deleted. Delete the folder by hand.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nofolder
echo  NOTHING TO UNDO: there is no Drivers-backup folder on the desktop. Nothing was changed.
goto nothingend
:notmine
echo  NOTHING TO UNDO: that folder has no HOW-TO-RESTORE.txt note in it, so it
echo  was not made by the fix. It was left alone. Nothing was changed.
:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
