@echo off
setlocal
title Fix: Shared folder error 0x80004005
rem ------------------------------------------------------------------
rem  Fixes error 0x80004005, "Unspecified error", when you open a
rem  shared folder that has NO password (guest access) on a NAS,
rem  a router with a USB disk, or an old PC.
rem  Windows blocks guest access to shares, because anyone on the
rem  network could pretend to be that device.
rem  THE SAFE FIX: give the share a user name and a password on
rem  the NAS or the other PC, and sign in with them. Try that
rem  first.
rem  This script is the workaround for devices that cannot do
rem  that. It:
rem    1. notes the old setting in guest-access-backup.txt next
rem       to this file
rem    2. sets AllowInsecureGuestAuth to 1
rem  WARNING: this lowers protection. Use it only on a home
rem  network you trust, never on a laptop you take to public
rem  Wi-Fi. undo.bat blocks guest access again.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters"
set "POL=HKLM\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v AllowInsecureGuestAuth 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Guest access to shared folders right now:
if "%OLD%"=="0x1" (echo    allowed) else (echo    blocked)
echo.
echo  This script will allow it.
echo  WARNING: that lowers protection. Use it only on a home network you trust.
echo  The safe fix is a user name and password on the share.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0guest-access-backup.txt" echo %OLD%>"%~dp0guest-access-backup.txt"
reg add "%KEY%" /v AllowInsecureGuestAuth /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
reg query "%POL%" /v AllowInsecureGuestAuth 2>nul | find "0x0" >nul && (echo  Note: a policy on this PC also blocks guest access. Ask your administrator. & set "RC=1")
echo.
if "%RC%"=="0" echo  PASS: guest access to shared folders is allowed.
if not "%RC%"=="0" echo  FAIL: guest access is still blocked.
echo  Now open the shared folder again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
