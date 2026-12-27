@echo off
setlocal
title Fix: Network error 0x800704cf
rem ------------------------------------------------------------------
rem  Fixes error 0x800704cf, "The network location cannot be
rem  reached", when you open another PC or a shared folder.
rem  Every network adapter has a list of items it uses. One of
rem  them, "Client for Microsoft Networks", is what lets Windows
rem  open shared folders. If it is unticked, this error appears.
rem  This script:
rem    1. notes the adapters where it is unticked, in
rem       network-client-backup.txt next to this file
rem    2. ticks "Client for Microsoft Networks" on all adapters
rem  It changes no other network setting.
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
set "PS=powershell -NoProfile -Command"
set "LIST=%TEMP%\msclient-off.txt"
%PS% "Get-NetAdapterBinding -ComponentID ms_msclient | Where-Object {-not $_.Enabled} | ForEach-Object {$_.Name}" > "%LIST%"
echo.
echo  Adapters where "Client for Microsoft Networks" is unticked:
for %%S in ("%LIST%") do if %%~zS==0 echo    (none)
for /f "usebackq delims=" %%A in ("%LIST%") do echo    %%A
echo.
echo  This script will tick it on all adapters.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0network-client-backup.txt" copy /y "%LIST%" "%~dp0network-client-backup.txt" >nul
%PS% "Enable-NetAdapterBinding -Name '*' -ComponentID ms_msclient"
set "RC=0"
%PS% "if (Get-NetAdapterBinding -ComponentID ms_msclient | Where-Object {-not $_.Enabled}) {exit 1}" || set "RC=1"
del "%LIST%" >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: Client for Microsoft Networks is ticked on every adapter.
if "%RC%"=="1" echo  FAIL: it could not be ticked on every adapter.
echo  Now open the other PC or the shared folder again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
