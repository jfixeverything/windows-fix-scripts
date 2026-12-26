@echo off
setlocal
title Password never expires
rem ------------------------------------------------------------------
rem  Stops Windows from asking you to change your password every
rem  few weeks ("Your password has expired and must be changed").
rem  It ticks "Password never expires" for the account you are signed
rem  in with. Your password itself is not changed or shown.
rem  Works for local accounts. A Microsoft account or a work account
rem  follows the rules of Microsoft or of your company instead.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
rem --- Remember who is signed in before asking for administrator rights ---
if not defined WHO set "WHO=%USERNAME%"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Account: %WHO%
echo.
echo  Before:
powershell -NoProfile -Command "$u = Get-LocalUser -Name $env:WHO; if ($u.PasswordExpires) { '   the password expires on ' + $u.PasswordExpires.ToString('d MMMM yyyy') } else { '   the password never expires' }"
echo.
rem --- For undo.bat: note whether the password could expire before this change (first run only) ---
if not exist "%~dp0password-expires-before.txt" powershell -NoProfile -Command "$env:WHO + '|' + (Get-CimInstance Win32_UserAccount -Filter 'LocalAccount=True' | Where-Object Name -eq $env:WHO).PasswordExpires" > "%~dp0password-expires-before.txt" 2>nul
echo  Ticking "Password never expires"...
powershell -NoProfile -Command "Set-LocalUser -Name $env:WHO -PasswordNeverExpires $true"
echo.
echo  After:
set "RC=1"
powershell -NoProfile -Command "$u = Get-LocalUser -Name $env:WHO; if ($u.PasswordExpires) { '   the password expires on ' + $u.PasswordExpires.ToString('d MMMM yyyy'); exit 1 } else { '   the password never expires'; exit 0 }"
if not errorlevel 1 set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: Windows will not ask %WHO% for a new password again.
if "%RC%"=="1" echo  FAIL: the account could not be changed. Is it a local account?
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
