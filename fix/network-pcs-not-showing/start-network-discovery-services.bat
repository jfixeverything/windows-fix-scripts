@echo off
setlocal
title Fix: Network is empty
rem ------------------------------------------------------------------
rem  Fixes an empty Network folder in File Explorer: the NAS and
rem  the other PCs are not listed, and this PC is not seen by
rem  the others.
rem  Windows finds devices with two services:
rem    fdPHost   Function Discovery Provider Host
rem    FDResPub  Function Discovery Resource Publication
rem  This script:
rem    1. notes how both services are set, in
rem       discovery-services-backup.txt next to this file
rem    2. sets both to start automatically
rem    3. starts both
rem  It does not change the firewall and does not switch on the
rem  old SMB 1 protocol.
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
set "BAK=%~dp0discovery-services-backup.txt"
set "S1=3"
set "S2=3"
for /f "tokens=3" %%A in ('reg query HKLM\SYSTEM\CurrentControlSet\Services\fdPHost /v Start ^| find "REG_DWORD"') do set /a S1=%%A
for /f "tokens=3" %%A in ('reg query HKLM\SYSTEM\CurrentControlSet\Services\FDResPub /v Start ^| find "REG_DWORD"') do set /a S2=%%A
echo.
echo  The two discovery services:
if "%S1%"=="4" (echo    Function Discovery Provider Host          DISABLED) else (echo    Function Discovery Provider Host          enabled)
if "%S2%"=="4" (echo    Function Discovery Resource Publication   DISABLED) else (echo    Function Discovery Resource Publication   enabled)
echo.
echo  This script sets both to start automatically, and starts them.
echo.
if "%AUTO%"=="0" pause
if not exist "%BAK%" (>"%BAK%" echo %S1% %S2%)
sc config fdPHost start= auto >nul
sc config FDResPub start= auto >nul
net start fdPHost >nul 2>&1
net start FDResPub >nul 2>&1
set "RC=0"
sc query fdPHost | find "RUNNING" >nul || set "RC=1"
sc query FDResPub | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: both discovery services are running.
if "%RC%"=="1" echo  FAIL: a service could not be started.
echo  Now open Network in File Explorer and press F5. The list can take a minute to fill.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
