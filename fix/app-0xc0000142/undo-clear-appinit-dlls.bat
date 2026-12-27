@echo off
setlocal
title Undo: Program error 0xc0000142
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the AppInit_DLLs entries back the way they were before
rem  the fix, from the appinit-backup-*.reg files the fix saved
rem  next to itself.
rem  If those files are not there, it changes nothing.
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
if not exist "%~dp0appinit-backup-*.reg" goto nobackup
echo.
echo  This script will put the saved AppInit_DLLs entries back.
echo  If they stopped programs from starting before, they will again.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
for %%F in ("%~dp0appinit-backup-*.reg") do (reg import "%%F" >nul 2>&1 || set "RC=1")
echo.
if "%RC%"=="0" del "%~dp0appinit-backup-*.reg" & echo  PASS: the entries are back as they were before the fix.
if not "%RC%"=="0" echo  FAIL: an entry could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: no appinit-backup files were found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
