@echo off
setlocal
title AutoPlay
rem ------------------------------------------------------------------
rem  Switches AutoPlay off, or on again, for your user account.
rem  AutoPlay is what makes Windows react by itself when you plug in a
rem  USB stick, a memory card or a phone. With it off, nothing opens or
rem  starts on its own: you open the drive yourself in File Explorer.
rem  It is the same switch as Settings - Devices - AutoPlay.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = no questions, switches it off.
rem ------------------------------------------------------------------
set "K=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers"
set "PICK=1"
echo.
echo  AutoPlay for USB sticks, memory cards and phones
echo.
echo    1 = switch AutoPlay OFF
echo    2 = switch AutoPlay ON again (Windows default)
echo.
if /i not "%~1"=="/auto" choice /c 12 /n /m "  Press 1 or 2: "
if /i not "%~1"=="/auto" set "PICK=%errorlevel%"

set "WANT=1"
if "%PICK%"=="2" set "WANT=0"
rem --- For undo.bat: remember the setting from before (first run only) ---
if not exist "%~dp0autoplay-before.txt" (
  >"%~dp0autoplay-before.txt" echo DisableAutoplay notset
  for /f "tokens=3" %%v in ('reg query "%K%" /v DisableAutoplay 2^>nul ^| find "DisableAutoplay"') do >"%~dp0autoplay-before.txt" echo DisableAutoplay %%v
)
reg add "%K%" /v DisableAutoplay /t REG_DWORD /d %WANT% /f >nul

rem --- Read the value back to check it ---
set "NOW="
for /f "tokens=3" %%v in ('reg query "%K%" /v DisableAutoplay 2^>nul ^| find "DisableAutoplay"') do set "NOW=%%v"
echo.
if "%NOW%"=="0x1" echo   AutoPlay is now: OFF
if "%NOW%"=="0x0" echo   AutoPlay is now: ON
echo.
set "RC=1"
if "%NOW%"=="0x%WANT%" set "RC=0"
if "%RC%"=="0" echo  PASS: the setting was changed.
if "%RC%"=="1" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%
