@echo off
setlocal
title Undo: AutoPlay
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the AutoPlay switch of your user account back to what it was
rem  before the first run of the AutoPlay file (on, off, or never set).
rem  It reads the old value from autoplay-before.txt, which that file
rem  saved next to itself. If that note is not there, it changes
rem  nothing. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "K=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers"
set "BEFORE=%~dp0autoplay-before.txt"

echo.
echo  Undo: AutoPlay for USB sticks, memory cards and phones
echo.
if exist "%BEFORE%" goto havefile
echo  NOTHING TO UNDO: autoplay-before.txt is not next to this file.
echo  The AutoPlay file was not run from this folder, or it was already
echo  undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
set "OLD="
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do if /i "%%a"=="DisableAutoplay" set "OLD=%%b"
set "OLDOK=0"
if /i "%OLD%"=="notset" set "OLDOK=1"
echo %OLD%| findstr /r /i "^0x[0-9a-f][0-9a-f]*$" >nul && set "OLDOK=1"
if "%OLDOK%"=="1" goto valueok
echo  FAIL: autoplay-before.txt cannot be read. Nothing was changed.
echo  You can set AutoPlay by hand in Settings, Devices, AutoPlay.
echo.
if "%AUTO%"=="0" pause
exit /b 1
:valueok
set "OLDTEXT=never set (Windows default: AutoPlay on)"
if /i "%OLD%"=="0x0" set "OLDTEXT=ON"
if /i "%OLD%"=="0x1" set "OLDTEXT=OFF"
echo  This script will put AutoPlay back to what it was before: %OLDTEXT%
echo.
if "%AUTO%"=="0" pause

if /i "%OLD%"=="notset" reg delete "%K%" /v DisableAutoplay /f >nul 2>&1
if /i not "%OLD%"=="notset" reg add "%K%" /v DisableAutoplay /t REG_DWORD /d %OLD% /f >nul

rem --- Read the value back to check it ---
set "NOW=notset"
for /f "tokens=3" %%v in ('reg query "%K%" /v DisableAutoplay 2^>nul ^| find "DisableAutoplay"') do set "NOW=%%v"
set "RESULT=FAIL"
if /i "%NOW%"=="%OLD%" set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: AutoPlay is back to what it was before: %OLDTEXT%
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be put back. Set it by hand in Settings, Devices, AutoPlay.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RESULT%"=="PASS" move /y "%BEFORE%" "%BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
