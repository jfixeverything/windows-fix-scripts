@echo off
setlocal
title Undo: Windows Update 0x80072ee2
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches the firewall rules on again that the fix switched
rem  off. It reads their names from the note the fix saved next to
rem  itself: firewall-rules-backup.txt.
rem  If that file is not there, it changes nothing.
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
set "BAK=%~dp0firewall-rules-backup.txt"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will switch the saved outbound block rules on again.
echo.
if "%AUTO%"=="0" pause
powershell -NoProfile -Command "Get-Content '%BAK%' | ForEach-Object { Enable-NetFirewallRule -Name $_ -ErrorAction Stop }"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the rules are switched on again, as before the fix.
if not "%RC%"=="0" echo  FAIL: a rule could not be switched on again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: firewall-rules-backup.txt was not found next to this file.
echo.
if "%AUTO%"=="0" pause
exit /b 0
