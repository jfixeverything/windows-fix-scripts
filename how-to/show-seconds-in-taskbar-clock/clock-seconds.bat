@echo off
setlocal
title Clock seconds
rem ------------------------------------------------------------------
rem  Shows the seconds in the taskbar clock of Windows 10.
rem  Run it again to hide them: it switches between on and off.
rem  It changes one value, for your own user account only:
rem    HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced
rem    ShowSecondsInSystemClock = 1
rem  Then it restarts Windows Explorer, so the clock picks it up.
rem  Your open programs keep running; open folder windows are closed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
echo.

rem --- Is it on now? ---
set "NOW=off"
reg query "%KEY%" /v ShowSecondsInSystemClock 2>nul | find "0x1" >nul && set "NOW=on"

rem --- for undo.bat: remember how it was before the first run
if not exist "%~dp0clock-seconds-before.txt" echo seconds=%NOW%> "%~dp0clock-seconds-before.txt"
if "%NOW%"=="off" (
  echo  Seconds are off. Turning them ON...
  reg add "%KEY%" /v ShowSecondsInSystemClock /t REG_DWORD /d 1 /f >nul
  set "WANT=on"
) else (
  echo  Seconds are on. Turning them OFF...
  reg delete "%KEY%" /v ShowSecondsInSystemClock /f >nul
  set "WANT=off"
)

rem --- Restart Windows Explorer so the clock picks it up ---
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul || start "" explorer.exe
timeout /t 4 /nobreak >nul

rem --- Check ---
set "NOW=off"
reg query "%KEY%" /v ShowSecondsInSystemClock 2>nul | find "0x1" >nul && set "NOW=on"
echo.
set "RC=1"
if "%NOW%"=="%WANT%" set "RC=0"
if "%RC%"=="0" echo  PASS: the taskbar clock now has seconds %NOW%.
if "%RC%"=="1" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%
