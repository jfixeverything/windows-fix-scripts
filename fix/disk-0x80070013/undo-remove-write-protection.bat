@echo off
setlocal
title Undo: Write-protected 0x80070013
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the read-only mark again on the drive the fix cleared it
rem  from. It reads the drive letter from the note the fix saved
rem  next to itself: write-protect-backup.txt.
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
set "BAK=%~dp0write-protect-backup.txt"
if not exist "%BAK%" goto nobackup
set /p DRV=<"%BAK%"
if not exist %DRV%:\ goto nobackup
echo.
echo  This script will mark drive %DRV%: as read-only again.
echo.
if "%AUTO%"=="0" pause
(echo select volume %DRV%& echo attributes disk set readonly) > "%TEMP%\wp-set.txt"
diskpart /s "%TEMP%\wp-set.txt" >nul
set "RC=%errorlevel%"
del "%TEMP%\wp-set.txt" >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: drive %DRV%: is read-only again, as before the fix.
if not "%RC%"=="0" echo  FAIL: the mark could not be set.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no drive letter was saved by the fix, or that drive is not connected.
echo.
if "%AUTO%"=="0" pause
exit /b 0
