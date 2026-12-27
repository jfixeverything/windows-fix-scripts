@echo off
setlocal
title Fix: Windows Update 0x8024402c
rem ------------------------------------------------------------------
rem  Fixes Windows Update error 0x8024402c, which means Windows
rem  cannot find the update server. The usual cause is a leftover
rem  proxy setting for Windows' own services (WinHTTP), often from a
rem  VPN, an office network or an ad blocker that is long gone.
rem  This script:
rem    1. shows the current WinHTTP proxy setting
rem    2. resets it to "Direct access (no proxy server)"
rem    3. clears the DNS cache
rem  The old proxy is noted in winhttp-proxy-backup.txt next to this
rem  file, so undo.bat can put it back.
rem  Your browser's proxy settings are not touched.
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
set "OLD="
for /f "tokens=2,* delims=:" %%A in ('netsh winhttp show proxy ^| find "Proxy Server(s)"') do set "OLD=%%A:%%B"
if defined OLD set "OLD=%OLD: =%"
echo.
echo  WinHTTP proxy right now:
if defined OLD echo    Proxy server: %OLD%
if not defined OLD echo    Direct access (no proxy server)
echo.
echo  This script will reset it to direct access and clear the DNS cache.
echo.
if "%AUTO%"=="0" pause
rem --- For undo.bat: keep the first note, a second run must not overwrite it ---
if defined OLD if not exist "%~dp0winhttp-proxy-backup.txt" echo %OLD%>"%~dp0winhttp-proxy-backup.txt"
netsh winhttp reset proxy >nul
ipconfig /flushdns >nul
set "RC=1"
netsh winhttp show proxy | find "Direct access" >nul && set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: Windows services now connect directly, and the DNS cache is cleared.
if "%RC%"=="1" echo  FAIL: the proxy setting could not be reset.
echo  Now open Windows Update and click "Check for updates".
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
