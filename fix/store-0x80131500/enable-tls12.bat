@echo off
setlocal
title Fix: Store error 0x80131500
rem ------------------------------------------------------------------
rem  Fixes Microsoft Store error 0x80131500, "Try that again.
rem  Page could not be loaded", when TLS 1.2 is switched off.
rem  TLS 1.2 is the security protocol the Store needs. It is a
rem  tick box in Internet Options, on the Advanced tab. Old tuning
rem  guides and some tools untick it.
rem  This script:
rem    1. notes the old setting in tls-setting-backup.txt next to
rem       this file
rem    2. switches TLS 1.2 on, and leaves the other protocol
rem       boxes as they are
rem  The setting belongs to the user who is signed in. Run it
rem  while signed in as the user who has the Store problem.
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
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v SecureProtocols 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
set "NEW=0xA80"
if not "%OLD%"=="ABSENT" set /a "NEW=%OLD% | 0x800"
echo.
echo  TLS 1.2 right now:
set "T=1"
if not "%OLD%"=="ABSENT" set /a "T=%OLD% & 0x800"
if "%T%"=="0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch TLS 1.2 on. Other protocol boxes stay as they are.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0tls-setting-backup.txt" echo %OLD%>"%~dp0tls-setting-backup.txt"
reg add "%KEY%" /v SecureProtocols /t REG_DWORD /d %NEW% /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: TLS 1.2 is switched on.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now close the Microsoft Store and open it again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
