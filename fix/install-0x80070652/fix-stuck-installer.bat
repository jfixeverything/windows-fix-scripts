@echo off
setlocal
title Fix: Install error 0x80070652
rem ------------------------------------------------------------------
rem  Fixes error 0x80070652 (also shown as error 1618), "Another
rem  installation is already in progress", when you install a
rem  program or an update.
rem  Windows installs one thing at a time. If an earlier setup is
rem  stuck in the background, every new one is refused.
rem  This script:
rem    1. lists the Windows Installer processes that are running
rem    2. ends them
rem    3. stops the Windows Installer service, so it starts fresh
rem       the next time you install something
rem  Do not run it while an installation you want is still working:
rem  that installation would be cancelled.
rem  There is no setting to put back, so undo.bat has nothing to do.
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
echo.
echo  Windows Installer processes running right now:
tasklist /fi "imagename eq msiexec.exe" | find /i "msiexec"
if errorlevel 1 echo    (none)
echo.
echo  This script will end them and stop the Windows Installer service.
echo.
if "%AUTO%"=="0" pause
taskkill /f /im msiexec.exe >nul 2>&1
net stop msiserver /y >nul 2>&1
timeout /t 2 /nobreak >nul
set "RC=0"
tasklist /fi "imagename eq msiexec.exe" | find /i "msiexec" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: no installation is running any more.
if "%RC%"=="1" echo  FAIL: a Windows Installer process is still running. Restart the PC.
echo  Now run your installer again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
