@echo off
setlocal
title Fix: Windows Update 0x80072ee2
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80072ee2 and 0x8024402f, which
rem  mean the connection to the update servers timed out.
rem  If websites work but updates never do, an outbound firewall
rem  rule may be blocking Windows Update. "Stop updates" tools and
rem  privacy tools add such rules.
rem  This script:
rem    1. lists every outbound BLOCK rule in Windows Firewall
rem    2. switches those rules off (it does not delete them)
rem    3. notes their names in firewall-rules-backup.txt next to
rem       this file, so undo.bat can switch them on again
rem  WARNING: if you made an outbound block rule on purpose, for
rem  example to keep one program off the internet, it is switched
rem  off too. Read the list the script shows before you continue.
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
echo  Outbound BLOCK rules that are switched on:
powershell -NoProfile -Command "$r = Get-NetFirewallRule -Direction Outbound -Action Block -Enabled True -ErrorAction SilentlyContinue; if ($r) { $r | ForEach-Object { '   ' + $_.DisplayName } } else { '   (none)' }"
echo.
echo  This script will switch those rules off. It does not delete them.
echo.
if "%AUTO%"=="0" pause
powershell -NoProfile -Command "$r = Get-NetFirewallRule -Direction Outbound -Action Block -Enabled True -ErrorAction SilentlyContinue; if ($r) { if (-not (Test-Path '%~dp0firewall-rules-backup.txt')) { $r.Name | Set-Content '%~dp0firewall-rules-backup.txt' }; $r | Disable-NetFirewallRule }; if (Get-NetFirewallRule -Direction Outbound -Action Block -Enabled True -ErrorAction SilentlyContinue) { exit 1 } else { exit 0 }"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: no outbound block rule is switched on any more.
if not "%RC%"=="0" echo  FAIL: a block rule could not be switched off.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
