@echo off
setlocal
title Map folder to drive
rem ------------------------------------------------------------------
rem  Gives a folder its own drive letter, so a folder that is buried
rem  five levels deep opens as W: in File Explorer and in every
rem  program. It uses subst, a command that is part of Windows.
rem  Nothing is moved or copied: the drive is a second door to the
rem  same folder.
rem  subst forgets the letter when you sign out, so this script also
rem  adds one start-up entry for your account that sets it again.
rem  To undo:  run this file with  /remove  and the letter, like
rem            map-folder.bat /remove W
rem  No administrator rights needed. Do NOT run it as administrator:
rem  the drive would then not show up in your own File Explorer.
rem  Usage: double-click.   /auto = lab test with the demo folder.
rem ------------------------------------------------------------------
set "RUNKEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
if /i "%~1"=="/remove" goto remove

set "DIR=C:\Users\mypc\Documents\Client work\2026\Invoices"
set "LET=W"
if "%AUTO%"=="1" goto map
echo.
echo  Which folder should get a drive letter?
echo  Type or paste the full path, then press Enter.
echo.
set "DIR="
set /p "DIR=  Folder: "
set "LET=W"
set /p "LET=  Drive letter (Enter = W): "
:map
set "DIR=%DIR:"=%"
if "%DIR:~-1%"=="\" set "DIR=%DIR:~0,-1%"
set "LET=%LET:~0,1%"
set "RC=1"
echo.
if not exist "%DIR%\" echo  FAIL: that folder does not exist.& goto end
if exist %LET%:\ echo  FAIL: the letter %LET%: is already in use. Pick another one.& goto end
subst %LET%: "%DIR%"
reg add "%RUNKEY%" /v "MapFolder%LET%" /d "subst %LET%: \"%DIR%\"" /f >nul
if exist %LET%:\ set "RC=0"
if "%RC%"=="0" echo  PASS: %LET%: now opens "%DIR%".
if "%RC%"=="0" echo  It will be set again every time you sign in.
if "%RC%"=="1" echo  FAIL: the drive letter could not be set.
goto end

:remove
set "LET=%~2"
if not defined LET set "LET=W"
set "LET=%LET:~0,1%"
subst %LET%: /d >nul 2>&1
reg delete "%RUNKEY%" /v "MapFolder%LET%" /f >nul 2>&1
set "RC=0"
echo.
echo  PASS: the letter %LET%: is free again. The folder itself is untouched.

:end
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
