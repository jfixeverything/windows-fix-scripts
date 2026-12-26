@echo off
setlocal
title Undo: Built-in Administrator
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches the built-in Administrator account back on or off, the
rem  way it was before the how-to file was first used from this folder.
rem  It reads that from builtin-administrator-before.txt, which the
rem  how-to saved next to itself. If that file is not here, it changes
rem  nothing. It cannot put back an old password: if the how-to gave
rem  the account a new password, that password stays.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BF=%~dp0builtin-administrator-before.txt"

rem --- Without the saved state from the how-to there is nothing to put back ---
if exist "%BF%" goto havefile
echo.
echo  Undo: Built-in Administrator account
echo.
echo  NOTHING TO UNDO: builtin-administrator-before.txt was not found next to this file.
echo  The how-to was not run from this folder, or its change was undone already.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: Built-in Administrator account
echo.

rem --- Read the saved state: True = it was on, False = it was off ---
set "OLD="
set /p OLD=<"%BF%"
set "OLDWORD="
if /i "%OLD%"=="True" set "OLDWORD=ON"
if /i "%OLD%"=="False" set "OLDWORD=OFF"
if defined OLDWORD goto oldok
echo  FAIL: builtin-administrator-before.txt does not say on or off.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 1
:oldok

rem --- The account is called Administrator in English Windows and something else in other languages ---
set "ADM=Administrator"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser | Where-Object { $_.SID -like 'S-1-5-21-*-500' }).Name"') do set "ADM=%%a"
set "NOW=?"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser '%ADM%').Enabled"') do set "NOW=%%a"

echo  Account name: %ADM%
if /i "%NOW%"=="True"  echo  Right now it is: ON
if /i "%NOW%"=="False" echo  Right now it is: OFF
echo  Before the how-to it was: %OLDWORD%
echo.
echo  This script will switch the account %OLDWORD% again.
echo  It cannot put back an old password. If the how-to gave the account
echo  a new password, that password stays. To change it by hand, open a
echo  Command Prompt as administrator and type:   net user "%ADM%" *
echo.
if "%AUTO%"=="0" pause

if /i "%OLD%"=="True" net user "%ADM%" /active:yes >nul 2>&1
if /i "%OLD%"=="False" net user "%ADM%" /active:no >nul 2>&1

rem --- Check the result ---
set "NOW=?"
for /f "delims=" %%a in ('powershell -NoProfile -Command "(Get-LocalUser '%ADM%').Enabled"') do set "NOW=%%a"
set "RESULT=FAIL"
if /i "%NOW%"=="%OLD%" set "RESULT=PASS"
rem --- The saved state has been used; remove it so a later run of the how-to saves a fresh one ---
if "%RESULT%"=="PASS" del /f /q "%BF%" >nul 2>&1
echo.
if "%RESULT%"=="PASS" echo  PASS: the %ADM% account is %OLDWORD% again, as before the how-to.
if "%RESULT%"=="FAIL" echo  FAIL: the account could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
