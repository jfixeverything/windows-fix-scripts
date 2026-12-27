@echo off
setlocal
title Undo: Store error 0x80073CF9
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Removes the folders that the fix created, if they are still
rem  empty. It reads the note the fix saved next to itself:
rem  store-folders-backup.txt.
rem  If that file is not there, it changes nothing.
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
set "BAK=%~dp0store-folders-backup.txt"
if not exist "%BAK%" goto nobackup
set /p MADE=<"%BAK%"
echo.
echo  This script will remove the empty folders that the fix created.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
echo %MADE% | find "A" >nul && (rd "%windir%\AUInstallAgent" 2>nul || set "RC=1")
echo %MADE% | find "B" >nul && (rd "%windir%\AppReadiness" 2>nul || set "RC=1")
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the folders the fix created are removed.
if not "%RC%"=="0" echo  FAIL: a folder is in use or not empty, and was left in place.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix did not create any folder, or it was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
