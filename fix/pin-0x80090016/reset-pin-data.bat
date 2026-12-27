@echo off
setlocal
title Fix: PIN error 0x80090016
rem ------------------------------------------------------------------
rem  Fixes "Something went wrong and your PIN isn't available"
rem  (error 0x80090016 or 0xd0000225) at sign-in or when you set
rem  up a PIN.
rem  Windows keeps the PIN data in a protected folder called Ngc.
rem  If that data is damaged, no PIN works and none can be made.
rem  This script:
rem    1. takes ownership of the Ngc folder
rem    2. renames it (nothing is deleted), so Windows makes a
rem       fresh, empty one
rem  The name of the old folder is noted in pin-data-backup.txt
rem  next to this file, so undo.bat can put it back.
rem  AFTER THIS, YOUR PIN AND FINGERPRINT OR FACE SIGN-IN ARE GONE.
rem  You sign in with your password and set up a new PIN.
rem  Make sure you know your password before you run it.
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
set "NGC=%windir%\ServiceProfiles\LocalService\AppData\Local\Microsoft\Ngc"
set "TAG=old-%RANDOM%"
echo.
echo  This script sets the PIN data folder aside, so Windows makes a fresh one.
echo.
echo  WARNING: your PIN, fingerprint and face sign-in will be gone.
echo  You will sign in with your PASSWORD and set up a new PIN.
echo  Close this window now if you do not know your password.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
if not exist "%NGC%" (echo  The PIN data folder does not exist. Nothing to do. & goto report)
takeown /f "%NGC%" /r /d y >nul 2>&1
icacls "%NGC%" /grant *S-1-5-32-544:F /t >nul 2>&1
ren "%NGC%" "Ngc.%TAG%" || set "RC=1"
if "%RC%"=="0" echo %TAG%>"%~dp0pin-data-backup.txt"
:report
echo.
if "%RC%"=="0" echo  PASS: the old PIN data is set aside. Windows will make a fresh folder.
if "%RC%"=="1" echo  FAIL: the folder could not be renamed. Restart the PC and run this again.
echo  Now open Settings, Accounts, Sign-in options, and add a new PIN.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
