@echo off
setlocal
title Fix: There are currently no power options available
rem ------------------------------------------------------------------
rem  Removes the NoClose policy value that hides Shut down, Restart and Sleep.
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
rem --- change the Policies key, and if you approve the admin prompt with a
rem --- different account, "current user" would point at the wrong person.
if not defined SID for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "SID=%%~i"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID% /auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID%' -Verb RunAs"
exit /b
:isadmin

set "UKEY=HKU\%SID%\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer"
set "MKEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"
set "LOG=%~dp0fix-poweroptions-log.txt"

echo.
echo  Fix: "There are currently no power options available"
echo.
echo  This script will:
echo    1. Save a backup of your policy key next to this file
echo    2. Remove the NoClose value for your user account
echo    3. Remove it for the whole PC too, if it is set there
echo    4. Restart Windows Explorer so the Start menu notices the change
echo       (open folder windows will close; the taskbar comes back by itself)
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started for user %SID% > "%LOG%"

rem --- Step 1 and 2: your user account ---
reg query "%UKEY%" /v NoClose >nul 2>&1
if errorlevel 1 goto usernotset
reg export "%UKEY%" "%~dp0poweroptions-policy-backup.reg" /y >nul
echo  Backup saved: poweroptions-policy-backup.reg
reg delete "%UKEY%" /v NoClose /f >> "%LOG%" 2>&1
echo  Removed NoClose for your user account.
goto checkmachine
:usernotset
echo  Your user account: the value is not set. Nothing to remove.

rem --- Step 3: the whole PC ---
:checkmachine
reg query "%MKEY%" /v NoClose >nul 2>&1
if errorlevel 1 goto verify
rem --- for undo.bat: save the whole-PC key too before the value is removed
reg export "%MKEY%" "%~dp0poweroptions-policy-machine-backup.reg" /y >nul 2>&1
reg delete "%MKEY%" /v NoClose /f >> "%LOG%" 2>&1
echo  Removed NoClose for the whole PC.

rem --- The Start menu only reads this setting when Explorer starts ---
:verify
echo  Restarting Windows Explorer...
rem  (Stop-Process ends it in a way that makes Windows start it again by itself)
powershell -NoProfile -Command "Stop-Process -Name explorer -Force" >> "%LOG%" 2>&1
timeout /t 6 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul
if errorlevel 1 echo  Explorer did not come back by itself. Press Ctrl+Shift+Esc, File, Run new task, type explorer.

rem --- Check the result ---
set "RESULT=PASS"
reg query "%UKEY%" /v NoClose >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
reg query "%MKEY%" /v NoClose >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is removed. Open Start and click the Power button.
if "%RESULT%"=="FAIL" echo  FAIL: the value is still there. See fix-poweroptions-log.txt next to this file.
echo  Restart needed: no (Explorer was restarted)
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
