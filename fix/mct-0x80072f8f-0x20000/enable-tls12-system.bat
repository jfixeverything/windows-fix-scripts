@echo off
setlocal
title Fix: Error 0x80072F8F
rem ------------------------------------------------------------------
rem  Fixes Media Creation Tool error 0x80072F8F - 0x20000,
rem  "There was a problem running this tool", when TLS 1.2 is
rem  switched off for the whole PC.
rem  TLS 1.2 is the security protocol that Microsoft servers
rem  require. Windows 10 has it on by default; two registry
rem  values can switch it off.
rem  This script:
rem    1. saves the current values in tls12-system-backup.reg
rem       next to this file
rem    2. sets Enabled = 1 and DisabledByDefault = 0 for TLS 1.2
rem  Restart the PC afterwards, then run the tool again.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client"
echo.
echo  TLS 1.2 settings for this PC right now:
reg query "%KEY%" 2>nul | find "REG_DWORD" || echo    (not set: Windows uses its default, which is ON)
echo.
echo  This script will switch TLS 1.2 on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0tls12-system-backup.reg" reg export "%KEY%" "%~dp0tls12-system-backup.reg" /y >nul 2>&1
if not exist "%~dp0tls12-system-backup.reg" echo none> "%~dp0tls12-system-backup.reg"
reg add "%KEY%" /v Enabled /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
reg add "%KEY%" /v DisabledByDefault /t REG_DWORD /d 0 /f >nul
if errorlevel 1 set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: TLS 1.2 is switched on for this PC.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now restart the PC, then run the Media Creation Tool again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
