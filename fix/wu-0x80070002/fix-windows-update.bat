@echo off
setlocal
title Fix: Windows Update 0x80070002
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80070002 and 0x80070003, which
rem  mean that downloaded update files are missing or damaged.
rem  It makes Windows start with a fresh update cache:
rem    1. stops the Windows Update and BITS services
rem    2. renames C:\Windows\SoftwareDistribution to
rem       SoftwareDistribution.old  (nothing is deleted)
rem    3. starts the two services again
rem  Windows then builds a new folder and downloads updates again.
rem  The name of the old folder is noted in update-cache-backup.txt
rem  next to this file, so undo.bat can put it back.
rem  Installed updates are not removed. Update history in Settings
rem  starts empty again; that is only the list, not the updates.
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
set "SD=%windir%\SoftwareDistribution"
set "OLD=SoftwareDistribution.old"
if exist "%windir%\%OLD%" set "OLD=SoftwareDistribution.old-%RANDOM%"
echo.
echo  This script will:
echo    1. Stop the Windows Update and BITS services
echo    2. Rename %SD%
echo       to %OLD%  (nothing is deleted)
echo    3. Start the services again
echo.
if "%AUTO%"=="0" pause
if not exist "%SD%" goto nofolder
echo  Stopping services...
net stop wuauserv /y >nul 2>&1
net stop bits /y >nul 2>&1
ren "%SD%" "%OLD%"
if errorlevel 1 goto failed
echo %OLD%>"%~dp0update-cache-backup.txt"
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
echo  PASS: the update cache was set aside as %OLD%.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0
:nofolder
echo.
echo  PASS: there is no update cache folder, so Windows will build a new one.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0
:failed
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
echo  FAIL: the folder could not be renamed. Restart the PC and run this again.
echo.
if "%AUTO%"=="0" pause
exit /b 1
