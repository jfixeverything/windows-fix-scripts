@echo off
setlocal
title Undo: Clock seconds
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the seconds in the taskbar clock back to how they were before
rem  fix.bat ran the first time: on or off.
rem  It reads that from clock-seconds-before.txt, which fix.bat saved
rem  next to this file. It changes the same one value as the fix and
rem  restarts Windows Explorer (open folder windows are closed).
rem  If that file is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
set "BF=%~dp0clock-seconds-before.txt"

echo.
echo  Undo: put the seconds in the taskbar clock back as they were before
echo.
if not exist "%BF%" goto nofile

rem --- How was it before the fix? ---
set "WAS="
findstr /i /c:"seconds=on" "%BF%" >nul 2>&1 && set "WAS=on"
findstr /i /c:"seconds=off" "%BF%" >nul 2>&1 && set "WAS=off"
if not defined WAS goto nofile

rem --- Is it on now? ---
set "NOW=off"
reg query "%KEY%" /v ShowSecondsInSystemClock 2>nul | find "0x1" >nul && set "NOW=on"
if "%NOW%"=="%WAS%" goto already

echo  Before the fix the seconds were %WAS%. Now they are %NOW%.
echo.
echo  This script will:
echo    1. Turn the seconds %WAS% again
echo    2. Restart Windows Explorer so the clock picks it up
echo       (your open programs keep running; open folder windows are closed)
echo.
if "%AUTO%"=="0" pause

if "%WAS%"=="on" reg add "%KEY%" /v ShowSecondsInSystemClock /t REG_DWORD /d 1 /f >nul 2>&1
if "%WAS%"=="off" reg delete "%KEY%" /v ShowSecondsInSystemClock /f >nul 2>&1

rem --- Restart Windows Explorer so the clock picks it up ---
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul || start "" explorer.exe
timeout /t 4 /nobreak >nul

rem --- Check ---
set "NOW=off"
reg query "%KEY%" /v ShowSecondsInSystemClock 2>nul | find "0x1" >nul && set "NOW=on"
set "RESULT=FAIL"
if "%NOW%"=="%WAS%" set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the taskbar clock has seconds %NOW% again, as before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nofile
echo  NOTHING TO UNDO: clock-seconds-before.txt is not next to this file,
echo  so the fix was not run from this folder. Nothing was changed.
goto nothingend
:already
echo  NOTHING TO UNDO: the seconds are %NOW%, the same as before the fix. Nothing was changed.
:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
