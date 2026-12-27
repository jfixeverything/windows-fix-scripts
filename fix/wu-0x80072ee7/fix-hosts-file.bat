@echo off
setlocal
title Fix: Windows Update 0x80072ee7
rem ------------------------------------------------------------------
rem  Fixes Windows Update error 0x80072ee7, "the server name or
rem  address could not be resolved". The usual cause is the hosts
rem  file: a small text file that can send a web address to the
rem  wrong place. Ad blockers, "privacy" tools and malware add
rem  lines to it that block Microsoft's update servers.
rem  This script:
rem    1. saves a copy of the hosts file next to itself
rem       (hosts-backup.txt), so undo.bat can put it back
rem    2. removes every line that mentions microsoft.com,
rem       windowsupdate.com or windows.com
rem    3. clears the DNS cache
rem  All other lines in the hosts file are kept.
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
set "HOSTS=%windir%\System32\drivers\etc\hosts"
echo.
echo  Lines in the hosts file that block Microsoft servers:
findstr /i /c:"microsoft.com" /c:"windowsupdate.com" /c:"windows.com" "%HOSTS%" | findstr /v /b /c:"#"
if errorlevel 1 echo    (none)
echo.
echo  This script will remove those lines and clear the DNS cache.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first copy, a second run must not overwrite it ---
if not exist "%~dp0hosts-backup.txt" copy /y "%HOSTS%" "%~dp0hosts-backup.txt" >nul
findstr /v /i /c:"microsoft.com" /c:"windowsupdate.com" /c:"windows.com" "%HOSTS%" > "%TEMP%\hosts.clean"
copy /y "%TEMP%\hosts.clean" "%HOSTS%" >nul
set "RC=%errorlevel%"
del "%TEMP%\hosts.clean" >nul 2>&1
ipconfig /flushdns >nul
findstr /i /c:"microsoft.com" /c:"windowsupdate.com" /c:"windows.com" "%HOSTS%" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the blocking lines are gone and the DNS cache is cleared.
if not "%RC%"=="0" echo  FAIL: the hosts file could not be changed. An antivirus may be protecting it.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
