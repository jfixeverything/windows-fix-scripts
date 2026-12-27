@echo off
setlocal
title Fix: Store error 0x80072EFD
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x80072EFD (also 0x80072EE7 and
rem  0x80072F7D), where the Store cannot connect, when a leftover
rem  proxy setting is the cause.
rem  A proxy is a go-between server. VPN tools, ad blockers and
rem  some malware switch one on. If that server is gone, the Store
rem  and other apps cannot connect.
rem  This script:
rem    1. notes the old setting in proxy-setting-backup.txt next
rem       to this file
rem    2. switches "Use a proxy server" off; the address is kept
rem    3. deletes the saved copy of the proxy setting; Windows
rem       builds it again from the new value
rem    4. closes the Microsoft Store, so it starts fresh
rem  The setting belongs to the user who is signed in.
rem  If your company or school network needs a proxy, do not run
rem  it there.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings"
set "OLD=0x0"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v ProxyEnable 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Proxy server right now:
if "%OLD%"=="0x1" (echo    Switched on) else (echo    Switched off)
reg query "%KEY%" /v ProxyServer 2>nul | find "REG_SZ"
echo.
echo  This script will switch the proxy off. The address is kept.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0proxy-setting-backup.txt" echo %OLD%>"%~dp0proxy-setting-backup.txt"
reg add "%KEY%" /v ProxyEnable /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
reg delete "%KEY%\Connections" /v DefaultConnectionSettings /f >nul 2>&1
reg delete "%KEY%\Connections" /v SavedLegacySettings /f >nul 2>&1
taskkill /f /im WinStore.App.exe >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: the proxy is switched off, and the Store is closed.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now open the Microsoft Store again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
