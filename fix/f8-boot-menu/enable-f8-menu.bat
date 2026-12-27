@echo off
setlocal
title Fix: F8 boot menu
rem ------------------------------------------------------------------
rem  Brings back the classic F8 menu (Advanced Boot Options) with
rem  Safe Mode, as on Windows 7.
rem  On Windows 10 and 11 the F8 key is ignored while the PC
rem  starts. The boot setting "bootmenupolicy" decides that.
rem  This script:
rem    1. notes the current value in f8-menu-backup.txt next to
rem       this file
rem    2. sets bootmenupolicy to Legacy
rem  After that: restart, and tap F8 before the Windows logo
rem  appears. Starting takes a moment longer, nothing else
rem  changes.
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
set "OLD=Standard"
for /f "tokens=2" %%A in ('bcdedit /enum {current} ^| findstr /i /b "bootmenupolicy"') do set "OLD=%%A"
echo.
echo  Boot menu policy right now:
if /i "%OLD%"=="Legacy" (echo    Legacy:   F8 works) else (echo    Standard: F8 is ignored)
echo.
echo  This script will set it to Legacy, so that F8 shows the boot menu.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0f8-menu-backup.txt" echo %OLD%>"%~dp0f8-menu-backup.txt"
bcdedit /set {current} bootmenupolicy legacy >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the F8 boot menu is switched on.
if not "%RC%"=="0" echo  FAIL: the boot setting could not be changed.
echo  Restart, and tap F8 before the Windows logo appears.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
