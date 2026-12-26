@echo off
setlocal
title New user account
rem ------------------------------------------------------------------
rem  Creates a new local user account on this PC (no Microsoft account
rem  and no email address needed) and, if you want, makes it an
rem  administrator.
rem  It asks for the name, a password and the account type first.
rem  Usage: double-click.
rem  /auto = no questions: creates an administrator named TestUser
rem          without a password. Only meant for testing this file.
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
set "NAME=TestUser"
set "PASS="
set "ADMIN=Y"
set "RESULT=FAIL"
echo.
echo  New local user account
echo.
if "%AUTO%"=="1" goto create

set "NAME="
set /p "NAME=  Name for the new account: "
if "%NAME%"=="" echo  STOP: no name typed. Nothing was changed.& goto end
net user "%NAME%" >nul 2>&1
if not errorlevel 1 echo  STOP: an account named %NAME% already exists. Nothing was changed.& goto end
echo.
echo  The password is shown on screen while you type. Use letters and digits;
echo  the account owner can change it later with Ctrl+Alt+Del.
set /p "PASS=  Password (or just press Enter for no password): "
echo.
choice /c YN /n /m "  Make %NAME% an administrator? Press Y or N: "
if errorlevel 2 set "ADMIN=N"
echo.

:create
rem --- The Administrators group has another name in other languages, so ask Windows for it ---
set "GRP=Administrators"
for /f "delims=" %%g in ('powershell -NoProfile -Command "(New-Object Security.Principal.SecurityIdentifier 'S-1-5-32-544').Translate([Security.Principal.NTAccount]).Value.Split('\')[1]"') do set "GRP=%%g"

if "%PASS%"=="" net user "%NAME%" /add >nul
if not "%PASS%"=="" net user "%NAME%" "%PASS%" /add >nul
if errorlevel 1 echo  FAIL: Windows refused to create the account. See the message above.& goto end
if "%ADMIN%"=="Y" net localgroup "%GRP%" "%NAME%" /add >nul

net user "%NAME%" >nul 2>&1
if not errorlevel 1 set "RESULT=PASS"
if "%RESULT%"=="PASS" if "%ADMIN%"=="Y" echo  PASS: account %NAME% created as an administrator.
if "%RESULT%"=="PASS" if "%ADMIN%"=="N" echo  PASS: account %NAME% created as a standard user.
if "%RESULT%"=="FAIL" echo  FAIL: the account was not created.
echo  It appears on the sign-in screen. Restart needed: no

:end
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
