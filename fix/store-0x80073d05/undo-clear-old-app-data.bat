@echo off
setlocal
title Undo: Store error 0x80073D05
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Moves the app data folders that the fix put aside back to
rem  where they were. It reads them from
rem  AppData\Local\Packages-leftovers-backup.
rem  If that folder is not there, it changes nothing.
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
set "BAK=%LOCALAPPDATA%\Packages-leftovers-backup"
if not exist "%BAK%\" goto nobackup
echo.
echo  This script will move the app data folders back to where they were.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
for /d %%D in ("%BAK%\*") do (if not exist "%LOCALAPPDATA%\Packages\%%~nxD\" move "%%D" "%LOCALAPPDATA%\Packages\" >nul || set "RC=1")
if "%RC%"=="0" rd "%BAK%" 2>nul
echo.
if "%RC%"=="0" echo  PASS: the app data folders are back where they were.
if not "%RC%"=="0" echo  FAIL: a folder could not be moved back. It is still in the backup folder.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix did not move any folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
