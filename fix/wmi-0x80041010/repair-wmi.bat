@echo off
setlocal
title Fix: WMI error 0x80041010
rem ------------------------------------------------------------------
rem  Fixes WMI error 0x80041010, "Invalid class", and other signs
rem  of a damaged WMI repository (0x80041002, 0x80041003 in
rem  installers, system tools and scripts).
rem  WMI is the part of Windows that programs ask for system
rem  information. This script:
rem    1. checks the WMI repository (winmgmt /verifyrepository)
rem    2. if it is damaged, repairs it and keeps what can be kept
rem       (winmgmt /salvagerepository)
rem    3. registers the standard Windows classes again
rem       (mofcomp cimwin32.mof)
rem    4. asks WMI a test question
rem  What it did is written to wmi-repair-report.txt next to this
rem  file. It does not delete the repository.
rem  A repair cannot be undone, so undo.bat has nothing to do.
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
set "REP=%~dp0wmi-repair-report.txt"
echo.
echo  This script checks the WMI repository and repairs it if needed.
echo.
if "%AUTO%"=="0" pause
echo WMI repair report %DATE% %TIME%> "%REP%"
echo  1. Checking the repository...
winmgmt /verifyrepository >> "%REP%" 2>&1
find /i "is consistent" "%REP%" >nul && (echo     It is consistent.) || (echo     It is damaged. Repairing... & winmgmt /salvagerepository >> "%REP%" 2>&1)
echo  2. Registering the standard Windows classes...
mofcomp "%windir%\System32\wbem\cimwin32.mof" >> "%REP%" 2>&1
if exist "%windir%\System32\wbem\en-US\cimwin32.mfl" mofcomp "%windir%\System32\wbem\en-US\cimwin32.mfl" >> "%REP%" 2>&1
echo  3. Asking WMI a test question...
set "RC=1"
powershell -NoProfile -Command "if ((Get-CimInstance Win32_OperatingSystem).Caption) {exit 0} else {exit 1}" >nul 2>&1 && set "RC=0"
echo Test question result: %RC% (0 = answered)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: WMI answers. The report is in wmi-repair-report.txt.
if "%RC%"=="1" echo  FAIL: WMI still does not answer. See wmi-repair-report.txt.
echo  Now restart the PC and try again what failed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
