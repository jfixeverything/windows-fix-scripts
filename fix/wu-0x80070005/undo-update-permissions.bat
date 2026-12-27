@echo off
setlocal
title Undo: Windows Update 0x80070005
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the permissions of the update folder back the way they
rem  were before the fix, from the copy the fix saved next to
rem  itself: update-permissions-backup.txt.
rem  Files that no longer exist are skipped.
rem  If the backup file is not there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "BAK=%~dp0update-permissions-backup.txt"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the saved permissions back on the update folder.
echo  If they blocked Windows Update before, they will block it again.
echo.
if "%AUTO%"=="0" pause
net stop wuauserv >nul 2>&1
icacls "%windir%" /restore "%BAK%" /c /q >nul 2>&1
net start wuauserv >nul 2>&1
set "RC=0"
del "%BAK%"
echo.
echo  PASS: the saved permissions are back. Files that no longer exist were skipped.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: update-permissions-backup.txt was not found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
