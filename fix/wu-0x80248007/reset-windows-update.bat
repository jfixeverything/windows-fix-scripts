@echo off
setlocal
title Fix: Windows Update 0x80248007
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80248007 and 0x80248014, which
rem  mean the update database on this PC is damaged or incomplete.
rem  It makes Windows rebuild the database from scratch:
rem    1. stops Windows Update, BITS and Cryptographic Services
rem    2. renames C:\Windows\SoftwareDistribution and
rem       C:\Windows\System32\catroot2  (nothing is deleted)
rem    3. starts the three services again
rem  The names of the old folders are noted in
rem  update-reset-backup.txt next to this file, for undo.bat.
rem  Installed updates stay installed. Only the update history
rem  list in Settings starts empty again.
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
set "TAG=old-%RANDOM%"
echo.
echo  This script will:
echo    1. Stop Windows Update, BITS and Cryptographic Services
echo    2. Rename SoftwareDistribution and catroot2  (nothing is deleted)
echo    3. Start the services again
echo.
if "%AUTO%"=="0" pause
echo  Stopping services...
net stop wuauserv /y >nul 2>&1
net stop bits /y >nul 2>&1
net stop cryptsvc /y >nul 2>&1
set "RC=0"
if exist "%windir%\SoftwareDistribution" ren "%windir%\SoftwareDistribution" "SoftwareDistribution.%TAG%" || set "RC=1"
set "CAT=no"
if exist "%windir%\System32\catroot2" ren "%windir%\System32\catroot2" "catroot2.%TAG%" && set "CAT=yes"
if "%RC%"=="0" echo %TAG% %CAT%>"%~dp0update-reset-backup.txt"
net start cryptsvc >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: the update database was set aside. Windows will build a new one.
if "%RC%"=="0" if "%CAT%"=="no" echo  Note: catroot2 was in use and was left as it is. That is fine.
if "%RC%"=="1" echo  FAIL: the folder could not be renamed. Restart the PC and run this again.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
