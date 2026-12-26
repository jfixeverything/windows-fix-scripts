@echo off
setlocal
title Fix: hosts file is blocking a website
rem ------------------------------------------------------------------
rem  Puts the Windows hosts file back to its default (no entries).
rem  Your current hosts file is kept as a backup in the same folder.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-hosts-log.txt"
set "HOSTS=%SystemRoot%\System32\drivers\etc\hosts"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: a website is blocked by the hosts file
echo.
echo  Active lines in your hosts file right now:
powershell -NoProfile -Command "Get-Content '%HOSTS%' | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') } | ForEach-Object { '    ' + $_ }"
echo.
echo  This script will:
echo    1. Keep a copy of your hosts file as hosts.backup in the same folder
echo    2. Replace the hosts file with the Windows default (no entries)
echo    3. Clear the DNS cache
echo.
echo  If YOU added lines to the hosts file on purpose (web development,
echo  an ad blocking list), they are removed. Copy them back from the backup.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"

attrib -r -s -h "%HOSTS%" >> "%LOG%" 2>&1
rem --- for undo.bat: a copy next to this file too (the copy of the first run is kept)
if not exist "%~dp0hosts-before.txt" copy /y "%HOSTS%" "%~dp0hosts-before.txt" >nul 2>&1
copy /y "%HOSTS%" "%HOSTS%.backup" >> "%LOG%" 2>&1
echo  Backup saved: %HOSTS%.backup
(
echo # Copyright ^(c^) 1993-2009 Microsoft Corp.
echo #
echo # This is a sample HOSTS file used by Microsoft TCP/IP for Windows.
echo #
echo # Each entry should be kept on an individual line. The IP address should
echo # be placed in the first column followed by the corresponding host name.
echo #
echo # localhost name resolution is handled within DNS itself.
echo #	127.0.0.1       localhost
echo #	::1             localhost
) > "%HOSTS%"
ipconfig /flushdns >> "%LOG%" 2>&1

set "RESULT=PASS"
powershell -NoProfile -Command "if (Get-Content '%HOSTS%' | Where-Object { $_.Trim() -and -not $_.Trim().StartsWith('#') }) { exit 1 } else { exit 0 }"
if errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the hosts file is back to default. Close your browser and open the site again.
if "%RESULT%"=="FAIL" echo  FAIL: the hosts file could not be replaced. Your antivirus may be protecting it. See the log.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
