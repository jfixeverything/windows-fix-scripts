@echo off
setlocal
title Fix: Windows Update 0x80070005
rem ------------------------------------------------------------------
rem  Fixes Windows Update error 0x80070005, "Access is denied".
rem  Windows downloads updates into the folder
rem  C:\Windows\SoftwareDistribution. If the permissions on that
rem  folder were changed (by a tweak tool, a "stop updates" tool,
rem  or malware), Windows may not write there any more.
rem  This script:
rem    1. stops the Windows Update service
rem    2. saves the current permissions of that folder to
rem       update-permissions-backup.txt next to this file
rem    3. puts the standard permissions back on the folder and
rem       everything in it
rem    4. starts the service again
rem  It deletes no files.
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
echo.
echo  Permissions on the update folder that say DENY:
icacls "%SD%" | find "DENY"
if errorlevel 1 echo    (none on the folder itself)
echo.
echo  This script will put the standard permissions back on that folder.
echo.
if "%AUTO%"=="0" pause
net stop wuauserv >nul 2>&1
if not exist "%~dp0update-permissions-backup.txt" icacls "%SD%" /save "%~dp0update-permissions-backup.txt" /t /c /q >nul 2>&1
icacls "%SD%" /reset /t /c /q >nul 2>&1
net start wuauserv >nul 2>&1
set "RC=0"
icacls "%SD%" | find "DENY" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the update folder has its standard permissions again.
if "%RC%"=="1" echo  FAIL: the permissions could not be changed.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
