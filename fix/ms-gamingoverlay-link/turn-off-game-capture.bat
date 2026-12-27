@echo off
setlocal
title Fix: ms-gamingoverlay
rem ------------------------------------------------------------------
rem  Stops the popup "You'll need a new app to open this
rem  ms-gamingoverlay link" that appears in games.
rem  Windows tries to open the Xbox Game Bar for game capture,
rem  but the Game Bar app was removed from this PC.
rem  This script:
rem    1. notes the two old values in game-capture-backup.txt
rem       next to this file
rem    2. sets AppCaptureEnabled = 0 and GameDVR_Enabled = 0
rem       for your user account
rem  Game capture and the Win+G shortcut are off afterwards.
rem  If you want the Game Bar instead, install "Xbox Game Bar"
rem  from the Microsoft Store and run undo.bat.
rem  Run it while signed in as the user who gets the popup.
rem  Needs administrator rights (it asks for them).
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
set "K1=HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR"
set "K2=HKCU\System\GameConfigStore"
set "O1=ABSENT"
set "O2=ABSENT"
for /f "tokens=3" %%A in ('reg query "%K1%" /v AppCaptureEnabled 2^>nul ^| find "REG_DWORD"') do set "O1=%%A"
for /f "tokens=3" %%A in ('reg query "%K2%" /v GameDVR_Enabled 2^>nul ^| find "REG_DWORD"') do set "O2=%%A"
echo.
echo  Game capture for this account:
if "%O1%%O2%"=="0x00x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off. The popup in games stops.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0game-capture-backup.txt" (>"%~dp0game-capture-backup.txt" echo %O1% %O2%)
reg add "%K1%" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg add "%K2%" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: game capture is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now start your game again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
