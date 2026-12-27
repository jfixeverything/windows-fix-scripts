@echo off
setlocal
title Fix: Printer error 0x00000709
rem ------------------------------------------------------------------
rem  Fixes error 0x00000709, "Operation could not be completed",
rem  when you try to set a default printer.
rem  The usual cause: Windows is set to manage the default printer
rem  itself, and keeps overruling your choice.
rem  This script:
rem    1. switches off "Let Windows manage my default printer"
rem       for your user account (one registry value)
rem    2. restarts the Print Spooler service
rem  The old value is noted in printer-default-backup.txt next to
rem  this file, so undo.bat can put it back.
rem  It does not remove printers or drivers.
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
echo  "Let Windows manage my default printer" right now:
if "%OLD%"=="0x1" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off and restart the Print Spooler.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0printer-default-backup.txt" echo %OLD%>"%~dp0printer-default-backup.txt"
reg add "%KEY%" /v LegacyDefaultPrinterMode /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
net stop spooler /y >nul 2>&1
net start spooler >nul 2>&1
sc query spooler | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: you now choose the default printer, and the spooler is running.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed, or the spooler did not start.
echo  Now right-click your printer and choose "Set as default" again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
