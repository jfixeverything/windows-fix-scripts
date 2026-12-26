@echo off
setlocal
title Undo: There are currently no power options available
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the NoClose policy value that fix.bat removed, for your
rem  user account and for the whole PC, with the number it had before.
rem  It reads it from poweroptions-policy-backup.reg and
rem  poweroptions-policy-machine-backup.reg next to this file.
rem  Shut down, Restart and Sleep are hidden again afterwards.
rem  If those files are not there, nothing is changed.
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

rem --- Read the old NoClose numbers from the backup files ---
set "UBK=%~dp0poweroptions-policy-backup.reg"
set "MBK=%~dp0poweroptions-policy-machine-backup.reg"
set "UVAL="
set "MVAL="
if exist "%UBK%" for /f "tokens=2 delims=:" %%v in ('type "%UBK%" ^| find /i """NoClose""=dword:"') do set "UVAL=%%v"
if exist "%MBK%" for /f "tokens=2 delims=:" %%v in ('type "%MBK%" ^| find /i """NoClose""=dword:"') do set "MVAL=%%v"
if not defined UVAL if not defined MVAL goto nothing

rem --- Remember WHO started this file, the same way fix.bat does, so that
rem --- "current user" still points at you after the admin prompt.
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

echo.
echo  Undo: put the NoClose policy value back as it was before the fix
echo.
echo  This script will:
if defined UVAL echo    - Set NoClose back to 0x%UVAL% for your user account
if defined MVAL echo    - Set NoClose back to 0x%MVAL% for the whole PC
echo    - Restart Windows Explorer so the Start menu notices the change
echo      (open folder windows will close; the taskbar comes back by itself)
echo.
echo  The Power button in Start will show no options again, like before the fix.
echo.
if "%AUTO%"=="0" pause

if defined UVAL reg add "%UKEY%" /v NoClose /t REG_DWORD /d 0x%UVAL% /f >nul 2>&1
if defined MVAL reg add "%MKEY%" /v NoClose /t REG_DWORD /d 0x%MVAL% /f >nul 2>&1

rem --- The Start menu only reads this setting when Explorer starts ---
echo  Restarting Windows Explorer...
powershell -NoProfile -Command "Stop-Process -Name explorer -Force" >nul 2>&1
timeout /t 6 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul
if errorlevel 1 echo  Explorer did not come back by itself. Press Ctrl+Shift+Esc, File, Run new task, type explorer.

rem --- Check the result ---
set "RESULT=PASS"
if not defined UVAL goto checkmachine
reg query "%UKEY%" /v NoClose >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
:checkmachine
if not defined MVAL goto report
reg query "%MKEY%" /v NoClose >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
:report
echo.
if "%RESULT%"=="PASS" echo  PASS: the NoClose value is back as it was before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the value could not be put back.
echo  Restart needed: no (Explorer was restarted)
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: no backup file with a NoClose value is next to this file,
echo  so the fix did not remove anything from this folder. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
