@echo off
setlocal
title Fix: Default printer
rem ------------------------------------------------------------------
rem  Stops Windows changing your default printer by itself.
rem  With "Let Windows manage my default printer" switched on,
rem  the printer you used last becomes the default.
rem  This script:
rem    1. notes the old value in default-printer-backup.txt next
rem       to this file
rem    2. sets LegacyDefaultPrinterMode = 1 for your account,
rem       which switches that feature off
rem  Afterwards, set your default printer once more; it stays.
rem  Run it while signed in as the user who has the problem.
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
set "KEY=HKCU\Software\Microsoft\Windows NT\CurrentVersion\Windows"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v LegacyDefaultPrinterMode 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  "Let Windows manage my default printer":
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off, so that your default printer stays.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0default-printer-backup.txt" echo %OLD%>"%~dp0default-printer-backup.txt"
reg add "%KEY%" /v LegacyDefaultPrinterMode /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows no longer changes your default printer.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now set your default printer once more: Settings, Devices, Printers and scanners.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
