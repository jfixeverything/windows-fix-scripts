@echo off
setlocal
title Undo: Password never expires
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Removes the tick at "Password never expires" again for the
rem  account that "Password never expires" changed, if that tick was
rem  not there before. It reads this from password-expires-before.txt,
rem  which that file saved next to itself. If it is not there, it
rem  changes nothing. Your password itself is not changed or shown.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BEFORE=%~dp0password-expires-before.txt"

if not exist "%BEFORE%" goto nobefore
rem --- The saved line looks like:  accountname|True   (True = the password could expire) ---
set "WHO="
set "OLD="
for /f "usebackq tokens=1,2 delims=|" %%a in ("%BEFORE%") do set "WHO=%%a" & set "OLD=%%b"
if /i not "%OLD%"=="True" goto wasticked

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo for: Password never expires
echo.
echo  Account: %WHO%
echo.
echo  This script will remove the tick at "Password never expires" for
echo  this account, as it was before. Your password is not changed.
echo.
echo  Windows will then ask for a new password again every few weeks.
echo  If the password is already older than that, Windows asks for a new
echo  one the next time you sign in.
echo.
if "%AUTO%"=="0" pause

powershell -NoProfile -Command "Set-LocalUser -Name $env:WHO -PasswordNeverExpires $false"
set "RC=1"
powershell -NoProfile -Command "if ((Get-CimInstance Win32_UserAccount -Filter 'LocalAccount=True' | Where-Object Name -eq $env:WHO).PasswordExpires) { exit 0 } else { exit 1 }"
if not errorlevel 1 set "RC=0"
echo.
if "%RC%"=="1" goto failed
rem --- Used up: the next run of "Password never expires" saves a fresh one ---
del /q "%BEFORE%" >nul 2>&1
echo  PASS: the password of %WHO% can expire again, as before.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:failed
echo  FAIL: the account could not be changed. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

:nobefore
echo.
echo  NOTHING TO UNDO: password-expires-before.txt was not found next to this file.
echo  "Password never expires" was not run from this folder, or it was already undone.
goto nothingend

:wasticked
del /q "%BEFORE%" >nul 2>&1
echo.
echo  NOTHING TO UNDO: "Password never expires" was already ticked for this
echo  account before, so nothing was changed that could be put back.

:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
