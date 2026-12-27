@echo off
setlocal
title Undo: Error 0x80072F8F
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the TLS 1.2 values back as they were before the fix.
rem  It reads the copy the fix saved next to itself:
rem  tls12-system-backup.reg.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client"
set "BAK=%~dp0tls12-system-backup.reg"
if not exist "%BAK%" goto nobackup
echo.
echo  This script will put the TLS 1.2 values back as they were before the fix.
echo  If TLS 1.2 was switched off then, it will be off again.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
find "Windows Registry Editor" "%BAK%" >nul 2>&1 && (reg import "%BAK%" >nul 2>&1 || set "RC=1")
find "Windows Registry Editor" "%BAK%" >nul 2>&1 || (reg delete "%KEY%" /v Enabled /f >nul 2>&1 & reg delete "%KEY%" /v DisabledByDefault /f >nul 2>&1)
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the TLS 1.2 values are back as before the fix.
if not "%RC%"=="0" echo  FAIL: the values could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
