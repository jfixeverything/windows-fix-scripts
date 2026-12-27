@echo off
setlocal
title Fix: Windows Update 0x80072efe
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80072efe and 0x80072efd, which
rem  mean the secure connection to Microsoft was interrupted.
rem  Microsoft's servers only accept the TLS 1.2 security protocol
rem  or newer. If TLS 1.2 is switched off in the registry (by an
rem  old tweak or "hardening" tool), every connection is cut off.
rem  This script:
rem    1. saves the TLS 1.2 registry key to tls12-backup.reg next
rem       to this file, so undo.bat can put it back
rem    2. switches TLS 1.2 on for outgoing connections
rem  It makes the PC safer, not less safe. Restart afterwards.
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
echo  TLS 1.2 settings for outgoing connections:
reg query "%KEY%" 2>nul | find "REG_"
if errorlevel 1 echo    (no setting - TLS 1.2 is on, the Windows default)
echo.
echo  This script will switch TLS 1.2 on.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto verify
if not exist "%~dp0tls12-backup.reg" reg export "%KEY%" "%~dp0tls12-backup.reg" /y >nul
reg add "%KEY%" /v Enabled /t REG_DWORD /d 1 /f >nul || set "RC=1"
reg add "%KEY%" /v DisabledByDefault /t REG_DWORD /d 0 /f >nul || set "RC=1"
:verify
reg query "%KEY%" /v Enabled 2>nul | find "0x0" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: TLS 1.2 is switched on.
if "%RC%"=="1" echo  FAIL: the setting could not be changed.
echo  Now restart the PC, then check for updates again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
