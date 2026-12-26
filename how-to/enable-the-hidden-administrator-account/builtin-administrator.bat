@echo off
setlocal
title Built-in Administrator
rem ------------------------------------------------------------------
rem  Switches the hidden built-in Administrator account of Windows on
rem  (and gives it a password), or switches it off again.
rem  Use it as a spare key for a PC that is yours to manage, and switch
rem  it off when you no longer need it.
rem  Usage: double-click.
rem  /auto = no questions: switches the account on and leaves its
rem          password as it is. Only meant for testing this file.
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
set "RESULT=FAIL"
set "PICK=1"
set "PASS="
rem --- The account is called Administrator in English Windows and something else in other languages ---
set "ADM=Administrator"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser | Where-Object { $_.SID -like 'S-1-5-21-*-500' }).Name"') do set "ADM=%%a"
set "NOW=?"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser '%ADM%').Enabled"') do set "NOW=%%a"

echo.
echo  Built-in Administrator account
echo.
echo  Account name: %ADM%
if /i "%NOW%"=="True"  echo  Right now it is: ON
if /i "%NOW%"=="False" echo  Right now it is: OFF
echo.
if "%AUTO%"=="1" goto apply
echo    1 = Switch it on and set its password
echo    2 = Switch it off
echo.
choice /c 12 /n /m "  Press 1 or 2: "
set "PICK=%errorlevel%"
echo.
if "%PICK%"=="2" goto apply
echo  The password is shown on screen while you type. Use letters and digits.
set /p "PASS=  Password for %ADM%: "
if "%PASS%"=="" echo  STOP: no password typed. Nothing was changed.& goto end
echo.

:apply
if "%PICK%"=="1" if not "%PASS%"=="" net user "%ADM%" "%PASS%" >nul
if "%PICK%"=="1" if errorlevel 1 echo  FAIL: Windows refused the password. Nothing else was changed.& goto end
rem --- Save whether the account was on or off before the first change, for the undo file (an existing save is kept) ---
if not exist "%~dp0builtin-administrator-before.txt" if /i not "%NOW%"=="?" >"%~dp0builtin-administrator-before.txt" echo %NOW%
if "%PICK%"=="1" net user "%ADM%" /active:yes >nul
if "%PICK%"=="2" net user "%ADM%" /active:no >nul
set "WANT=True"
if "%PICK%"=="2" set "WANT=False"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser '%ADM%').Enabled"') do set "NOW=%%a"
if /i "%NOW%"=="%WANT%" set "RESULT=PASS"
if "%RESULT%"=="PASS" if "%PICK%"=="1" echo  PASS: the %ADM% account is ON. It is on the sign-in screen now.
if "%RESULT%"=="PASS" if "%PICK%"=="2" echo  PASS: the %ADM% account is OFF.
if "%RESULT%"=="FAIL" echo  FAIL: the account could not be changed.
echo  Restart needed: no

:end
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
