@echo off
setlocal
title Fix: Windows Script Host access is disabled on this machine
rem ------------------------------------------------------------------
rem  Removes the "Enabled" value that switches Windows Script Host off.
rem  Changes nothing else. A backup of the key is saved next to this file.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
set "SID="
:args
if "%~1"=="" goto argsdone
if /i "%~1"=="/auto" set "AUTO=1"
if /i "%~1"=="/sid" set "SID=%~2"
shift /1
goto args
:argsdone

rem --- Remember WHO started this file. Windows only lets administrators
rem --- change the whole-PC key, and if you approve the admin prompt with a
rem --- different account, "current user" would point at the wrong person.
if not defined SID for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "SID=%%~i"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID% /auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID%' -Verb RunAs"
exit /b
:isadmin

set "UKEY=HKU\%SID%\Software\Microsoft\Windows Script Host\Settings"
set "MKEY=HKLM\SOFTWARE\Microsoft\Windows Script Host\Settings"
set "LOG=%~dp0fix-wsh-log.txt"

echo.
echo  Fix: "Windows Script Host access is disabled on this machine"
echo.
echo  This script will:
echo    1. Save a backup of the settings key next to this file
echo    2. Remove the Enabled value for your user account
echo    3. Remove it for the whole PC too, if it is set there
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started for user %SID% > "%LOG%"

rem --- Step 1 and 2: your user account ---
reg query "%UKEY%" /v Enabled >nul 2>&1
if errorlevel 1 goto usernotset
reg export "%UKEY%" "%~dp0wsh-settings-backup.reg" /y >nul
echo  Backup saved: wsh-settings-backup.reg
reg delete "%UKEY%" /v Enabled /f >> "%LOG%" 2>&1
echo  Removed Enabled for your user account.
goto checkmachine
:usernotset
echo  Your user account: the value is not set. Nothing to remove.

rem --- Step 3: the whole PC ---
:checkmachine
reg query "%MKEY%" /v Enabled >nul 2>&1
if errorlevel 1 goto verify
rem  (for undo.bat: save the whole-PC key too, before the value is removed)
reg export "%MKEY%" "%~dp0wsh-settings-machine-backup.reg" /y >nul
reg delete "%MKEY%" /v Enabled /f >> "%LOG%" 2>&1
echo  Removed Enabled for the whole PC.

rem --- Check the result ---
:verify
set "RESULT=PASS"
reg query "%UKEY%" /v Enabled >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
reg query "%MKEY%" /v Enabled >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: Windows Script Host is enabled again. Run your script.
if "%RESULT%"=="FAIL" echo  FAIL: the value is still there. See fix-wsh-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
