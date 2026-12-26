@echo off
setlocal
title Undo: Run is blocked by restrictions
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the NoRun value that the fix file removed, so
rem  the Run box (Windows key + R) is blocked again, exactly as before the fix.
rem  It reads the backup files that the fix saved next to itself:
rem  run-box-policy-backup.reg (your user account) and
rem  run-box-policy-machine-backup.reg (the whole PC).
rem  If those files are not there, it changes nothing.
rem  It restarts Windows Explorer, like the fix does (open folder
rem  windows close; the taskbar comes back by itself).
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

set "UBAK=%~dp0run-box-policy-backup.reg"
set "MBAK=%~dp0run-box-policy-machine-backup.reg"

rem --- Without a backup file there is nothing this file may change ---
if exist "%UBAK%" goto havebackup
if exist "%MBAK%" goto havebackup
echo.
echo  NOTHING TO UNDO: there is no backup file next to this file.
echo  The fix was not run from this folder, it found nothing to remove,
echo  or it was already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebackup

rem --- Remember WHO started this file, the same way the fix file does ---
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
echo  Undo: Run is blocked by restrictions
echo.
echo  This script will put back what the fix removed:
if exist "%UBAK%" echo    - the settings key of your user account, from run-box-policy-backup.reg
if exist "%MBAK%" echo    - the settings key of the whole PC, from run-box-policy-machine-backup.reg
echo  Then it restarts Windows Explorer so the Run box notices the change
echo  (open folder windows will close; the taskbar comes back by itself).
echo  After that, the Run box (Windows key + R) is blocked again, as before the fix.
echo.
if "%AUTO%"=="0" pause

set "RESULT=PASS"

rem --- Your user account ---
if not exist "%UBAK%" goto machine
reg import "%UBAK%" >nul 2>&1
reg query "%UKEY%" /v NoRun >nul 2>&1
if errorlevel 1 goto userfail
echo  Put back: NoRun for your user account.
rem  (the backup is used up; rename it so a second run does nothing)
move /y "%UBAK%" "%UBAK%.undone" >nul
goto machine
:userfail
set "RESULT=FAIL"
echo  Could not put back NoRun for your user account.

rem --- The whole PC ---
:machine
if not exist "%MBAK%" goto finish
reg import "%MBAK%" >nul 2>&1
reg query "%MKEY%" /v NoRun >nul 2>&1
if errorlevel 1 goto machinefail
echo  Put back: NoRun for the whole PC.
move /y "%MBAK%" "%MBAK%.undone" >nul
goto finish
:machinefail
set "RESULT=FAIL"
echo  Could not put back NoRun for the whole PC.

:finish
rem --- Windows Explorer only reads this setting when Explorer starts ---
echo  Restarting Windows Explorer...
powershell -NoProfile -Command "Stop-Process -Name explorer -Force" >nul 2>&1
timeout /t 6 /nobreak >nul
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul
if errorlevel 1 echo  Explorer did not come back by itself. Press Ctrl+Shift+Esc, File, Run new task, type explorer.
echo.
if "%RESULT%"=="PASS" echo  PASS: the fix is undone. The Run box is blocked again, as before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: a value could not be put back. The backup file is still next to this file.
echo  Restart needed: no (Explorer was restarted)
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
