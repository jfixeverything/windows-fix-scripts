@echo off
setlocal
title Fix: Store error 0x80073CF9
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x80073CF9, where an app does not
rem  install or update.
rem  The Store installer expects two working folders inside the
rem  Windows folder: AUInstallAgent and AppReadiness. If one is
rem  missing, installs can fail with this code.
rem  This script:
rem    1. creates C:\Windows\AUInstallAgent if it is missing
rem    2. creates C:\Windows\AppReadiness if it is missing
rem    3. notes what it created in store-folders-backup.txt next
rem       to this file, so undo.bat can remove it again
rem  It deletes nothing and changes no setting.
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
set "A=%windir%\AUInstallAgent"
set "B=%windir%\AppReadiness"
echo.
echo  Working folders of the Store installer:
if exist "%A%\" (echo    AUInstallAgent   is there) else (echo    AUInstallAgent   is MISSING)
if exist "%B%\" (echo    AppReadiness     is there) else (echo    AppReadiness     is MISSING)
echo.
echo  This script will create the missing ones. It deletes nothing.
echo.
if "%AUTO%"=="0" pause
set "MADE="
if not exist "%A%\" (md "%A%" && set "MADE=%MADE% A")
if not exist "%B%\" (md "%B%" && set "MADE=%MADE% B")
if defined MADE if not exist "%~dp0store-folders-backup.txt" echo %MADE%>"%~dp0store-folders-backup.txt"
set "RC=0"
if not exist "%A%\" set "RC=1"
if not exist "%B%\" set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: both working folders are there.
if "%RC%"=="1" echo  FAIL: a folder could not be created.
echo  Now restart the PC, then install or update the app again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
