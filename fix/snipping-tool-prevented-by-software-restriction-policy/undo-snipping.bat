@echo off
setlocal
title Undo: Snipping Tool is blocked by policy
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the DisableSnippingTool value that the fix file removed, so
rem  the Snipping Tool is blocked again, exactly as before the fix.
rem  It reads the backup files that the fix saved next to itself:
rem  snipping-policy-backup.reg (your user account) and
rem  snipping-policy-machine-backup.reg (the whole PC).
rem  If those files are not there, it changes nothing.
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

set "UBAK=%~dp0snipping-policy-backup.reg"
set "MBAK=%~dp0snipping-policy-machine-backup.reg"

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

set "UKEY=HKU\%SID%\Software\Policies\Microsoft\TabletPC"
set "MKEY=HKLM\SOFTWARE\Policies\Microsoft\TabletPC"

echo.
echo  Undo: Snipping Tool is blocked by policy
echo.
echo  This script will put back what the fix removed:
if exist "%UBAK%" echo    - the settings key of your user account, from snipping-policy-backup.reg
if exist "%MBAK%" echo    - the settings key of the whole PC, from snipping-policy-machine-backup.reg
echo  After that, the Snipping Tool is blocked again, as before the fix.
echo.
if "%AUTO%"=="0" pause

set "RESULT=PASS"

rem --- Your user account ---
if not exist "%UBAK%" goto machine
reg import "%UBAK%" >nul 2>&1
reg query "%UKEY%" /v DisableSnippingTool >nul 2>&1
if errorlevel 1 goto userfail
echo  Put back: DisableSnippingTool for your user account.
rem  (the backup is used up; rename it so a second run does nothing)
move /y "%UBAK%" "%UBAK%.undone" >nul
goto machine
:userfail
set "RESULT=FAIL"
echo  Could not put back DisableSnippingTool for your user account.

rem --- The whole PC ---
:machine
if not exist "%MBAK%" goto finish
reg import "%MBAK%" >nul 2>&1
reg query "%MKEY%" /v DisableSnippingTool >nul 2>&1
if errorlevel 1 goto machinefail
echo  Put back: DisableSnippingTool for the whole PC.
move /y "%MBAK%" "%MBAK%.undone" >nul
goto finish
:machinefail
set "RESULT=FAIL"
echo  Could not put back DisableSnippingTool for the whole PC.

:finish
echo.
if "%RESULT%"=="PASS" echo  PASS: the fix is undone. The Snipping Tool is blocked again, as before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: a value could not be put back. The backup file is still next to this file.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
