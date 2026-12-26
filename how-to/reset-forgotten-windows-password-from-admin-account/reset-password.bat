@echo off
setlocal
title Reset a password
rem ------------------------------------------------------------------
rem  Sets a new password for a local user account whose password was
rem  forgotten. You must run it from an account that is an
rem  administrator on this PC.
rem  Only for accounts on a PC that is yours to manage.
rem  It works for local accounts. A Microsoft account (sign-in with an
rem  email address) has to be reset on the Microsoft website instead.
rem  Usage: double-click.
rem  /auto = no questions: sets the password of the account Anna to
rem          NewPass2026. Only meant for testing this file.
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
set "NAME=Anna"
set "PASS=NewPass2026"
set "RESULT=FAIL"
echo.
echo  Reset the password of a local account
echo.
if "%AUTO%"=="1" goto reset

echo  Accounts on this PC:
powershell -NoProfile -Command "Get-LocalUser | Where-Object Enabled | ForEach-Object { '    ' + $_.Name }"
echo.
set "NAME="
set /p "NAME=  Which account? Type its name: "
if "%NAME%"=="" echo  STOP: no name typed. Nothing was changed.& goto end
net user "%NAME%" >nul 2>&1
if errorlevel 1 echo  STOP: there is no account named %NAME%. Nothing was changed.& goto end
echo.
echo  The new password is shown on screen while you type. Use letters and digits.
set "PASS="
set /p "PASS=  New password for %NAME%: "
if "%PASS%"=="" echo  STOP: no password typed. Nothing was changed.& goto end
echo.

:reset
net user "%NAME%" "%PASS%" >nul
if errorlevel 1 echo  FAIL: Windows refused the new password. See the message above.& goto end
set "RESULT=PASS"
echo  PASS: the password of %NAME% is changed.
powershell -NoProfile -Command "'  Password last set: ' + (Get-LocalUser '%NAME%').PasswordLastSet"
echo  Restart needed: no

:end
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
