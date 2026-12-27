@echo off
setlocal
title Fix: App cannot open
rem ------------------------------------------------------------------
rem  Fixes "This app can't open" / "This app can't be opened
rem  using the Built-in Administrator account".
rem  Modern apps (Edge, Photos, Store, Calculator...) only run
rem  when User Account Control protects the account. For the
rem  built-in Administrator that protection is off by default.
rem  This script:
rem    1. notes the old value in admin-apps-backup.txt next to
rem       this file
rem    2. sets FilterAdministratorToken = 1, which is the policy
rem       "Admin Approval Mode for the Built-in Administrator
rem       account"
rem    3. warns you if User Account Control is switched off
rem       completely (EnableLUA = 0)
rem  This makes the account safer, not weaker. Restart the PC
rem  afterwards.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v FilterAdministratorToken 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
set "LUA=0x1"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v EnableLUA 2^>nul ^| find "REG_DWORD"') do set "LUA=%%A"
echo.
echo  Admin Approval Mode for the built-in Administrator:
if "%OLD%"=="0x1" (echo    Switched on) else (echo    Switched off)
echo.
echo  This script will switch it on, so that apps can open.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0admin-apps-backup.txt" echo %OLD%>"%~dp0admin-apps-backup.txt"
reg add "%KEY%" /v FilterAdministratorToken /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Admin Approval Mode for the built-in Administrator is on.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
if "%LUA%"=="0x0" echo  NOTE: User Account Control is switched off completely on this PC. Apps need it switched on too.
echo  Now restart the PC, sign in as Administrator, and open the app.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
