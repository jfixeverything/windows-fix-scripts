@echo off
setlocal
title Fix: Printer error 0x0000007e
rem ------------------------------------------------------------------
rem  Fixes error 0x0000007e, "Windows cannot connect to the
rem  printer. The specified module could not be found", with a
rem  shared network printer.
rem  RUN IT ON THE PC THAT SHOWS THE ERROR.
rem  Some printer drivers leave an entry called BIDI in the
rem  registry. It names a helper file from the other PC that
rem  this PC does not have, and the connection fails.
rem  This script:
rem    1. saves all printer entries to printer-bidi-backup.reg
rem       next to this file
rem    2. removes the BIDI entry from every printer that has one
rem    3. restarts the Print Spooler
rem  It removes no printer and no driver.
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
set "ROOT=HKLM\SYSTEM\CurrentControlSet\Control\Print\Printers"
echo.
echo  Printers with a leftover BIDI entry:
set "FOUND=0"
for /f "delims=" %%P in ('reg query "%ROOT%" 2^>nul ^| findstr /i /b "HKEY"') do reg query "%%P\CopyFiles\BIDI" >nul 2>&1 && (echo    %%~nxP & set "FOUND=1")
if "%FOUND%"=="0" echo    (none)
echo.
echo  This script will remove those entries and restart the Print Spooler.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
if "%FOUND%"=="0" goto report
if not exist "%~dp0printer-bidi-backup.reg" reg export "%ROOT%" "%~dp0printer-bidi-backup.reg" /y >nul
for /f "delims=" %%P in ('reg query "%ROOT%" 2^>nul ^| findstr /i /b "HKEY"') do reg query "%%P\CopyFiles\BIDI" >nul 2>&1 && (reg delete "%%P\CopyFiles\BIDI" /f >nul || set "RC=1")
net stop spooler /y >nul 2>&1
net start spooler >nul 2>&1
:report
echo.
if "%RC%"=="0" echo  PASS: no printer has a leftover BIDI entry.
if "%RC%"=="1" echo  FAIL: an entry could not be removed.
echo  Now connect to the shared printer again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
