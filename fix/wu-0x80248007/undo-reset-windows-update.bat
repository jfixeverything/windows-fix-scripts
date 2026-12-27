@echo off
setlocal
title Undo: Windows Update 0x80248007
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the old update folders back, the ones the fix set aside.
rem  The fresh folders Windows built after the fix are removed
rem  (they only hold downloads and can be rebuilt).
rem  It reads the note the fix saved: update-reset-backup.txt.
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
set "BAK=%~dp0update-reset-backup.txt"
if not exist "%BAK%" goto nobackup
for /f "tokens=1,2" %%A in ('type "%BAK%"') do set "TAG=%%A" & set "CAT=%%B"
if not exist "%windir%\SoftwareDistribution.%TAG%" goto nobackup
echo.
echo  This script will put the old update folders back.
echo.
if "%AUTO%"=="0" pause
net stop wuauserv /y >nul 2>&1
net stop bits /y >nul 2>&1
net stop cryptsvc /y >nul 2>&1
if exist "%windir%\SoftwareDistribution" rd /s /q "%windir%\SoftwareDistribution"
ren "%windir%\SoftwareDistribution.%TAG%" SoftwareDistribution
set "RC=%errorlevel%"
if "%CAT%"=="yes" if exist "%windir%\System32\catroot2.%TAG%" rd /s /q "%windir%\System32\catroot2" & ren "%windir%\System32\catroot2.%TAG%" catroot2
net start cryptsvc >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the old update folders are back in place.
if not "%RC%"=="0" echo  FAIL: the old folder could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no saved update folders were found.
echo.
if "%AUTO%"=="0" pause
exit /b 0
