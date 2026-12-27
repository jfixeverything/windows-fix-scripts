@echo off
setlocal
title Fix: Network error 0x80070043
rem ------------------------------------------------------------------
rem  Fixes error 0x80070043, "The network name cannot be found",
rem  when the list of network providers is damaged.
rem  Windows keeps a list of the parts that can open network
rem  addresses. The part for Windows file sharing is called
rem  LanmanWorkstation. If it is missing from the list (after a
rem  VPN or network drive tool was removed badly), shared folders
rem  cannot be found.
rem  This script:
rem    1. saves the list to network-providers-backup.reg next to
rem       this file
rem    2. adds LanmanWorkstation back to the list; other entries
rem       stay as they are
rem  It changes nothing else.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\NetworkProvider\Order"
set "CUR="
for /f "tokens=2,*" %%A in ('reg query "%KEY%" /v ProviderOrder 2^>nul ^| find "REG_SZ"') do set "CUR=%%B"
echo.
echo  Network providers on this PC:
echo    %CUR%
echo.
echo  This script will add LanmanWorkstation (Windows file sharing) if it is missing.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
echo ,%CUR%, | find /i ",LanmanWorkstation," >nul && goto report
if not exist "%~dp0network-providers-backup.reg" reg export "%KEY%" "%~dp0network-providers-backup.reg" /y >nul
if defined CUR (set "NEW=%CUR%,LanmanWorkstation") else (set "NEW=RDPNP,LanmanWorkstation,webclient")
reg add "%KEY%" /v ProviderOrder /t REG_SZ /d "%NEW%" /f >nul || set "RC=1"
:report
echo.
if "%RC%"=="0" echo  PASS: Windows file sharing is in the list of network providers.
if "%RC%"=="1" echo  FAIL: the list could not be changed.
echo  Now restart the PC and open the shared folder again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
