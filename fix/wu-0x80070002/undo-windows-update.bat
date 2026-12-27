@echo off
setlocal
title Undo: Windows Update 0x80070002
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the old Windows Update cache folder back, the one the fix
rem  set aside. The fresh cache Windows built after the fix is
rem  removed (it only holds downloads, Windows can fetch them again).
rem  It reads the note the fix saved next to itself:
rem  update-cache-backup.txt. If that file or the old folder is not
rem  there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BAK=%~dp0update-cache-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if not exist "%windir%\%OLD%" goto nobackup
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "SD=%windir%\SoftwareDistribution"
echo.
echo  Undo for the fix: Windows Update 0x80070002
echo.
echo  This script will put %OLD% back as the update cache.
echo.
if "%AUTO%"=="0" pause
net stop wuauserv /y >nul 2>&1
net stop bits /y >nul 2>&1
if exist "%SD%" rd /s /q "%SD%"
ren "%windir%\%OLD%" SoftwareDistribution
set "RC=%errorlevel%"
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the old update cache is back in place.
if not "%RC%"=="0" echo  FAIL: the old folder could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
:nobackup
echo.
echo  NOTHING TO UNDO: no saved update cache was found.
echo.
if "%AUTO%"=="0" pause
exit /b 0
