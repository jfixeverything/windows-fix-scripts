@echo off
setlocal
title Undo: The command prompt has been disabled by your administrator
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the DisableCMD policy value that the fix file removed.
rem  It reads the backup files the fix saved next to itself:
rem  cmd-policy-backup.reg (your user account) and
rem  cmd-policy-machine-backup.reg (the whole PC, if it was set there).
rem  After this the command prompt is blocked again, as before the fix.
rem  If no backup file is here, it changes nothing.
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

set "UBK=%~dp0cmd-policy-backup.reg"
set "MBK=%~dp0cmd-policy-machine-backup.reg"

rem --- Without a backup from the fix there is nothing to put back ---
if exist "%UBK%" goto havebackup
if exist "%MBK%" goto havebackup
echo.
echo  Undo: "The command prompt has been disabled by your administrator"
echo.
echo  NOTHING TO UNDO: no backup file was found next to this file.
echo  The fix was not run from this folder, or it found nothing to remove.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebackup

rem --- Remember WHO started this file, the same way the fix does, so
rem --- "current user" still points at you after the admin prompt.
if not defined SID for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "SID=%%~i"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID% /auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID%' -Verb RunAs"
exit /b
:isadmin

set "UKEY=HKU\%SID%\Software\Policies\Microsoft\Windows\System"
set "MKEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\System"
set "LOG=%~dp0undo-cmd-log.txt"

echo.
echo  Undo: "The command prompt has been disabled by your administrator"
echo.
echo  This script will put back what the fix removed:
if exist "%UBK%" echo    - the policy key of your user account, from cmd-policy-backup.reg
if exist "%MBK%" echo    - the policy key of the whole PC, from cmd-policy-machine-backup.reg
echo.
echo  After this the command prompt is blocked again, as it was before the fix.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started for user %SID% > "%LOG%"
set "RESULT=PASS"

rem --- Your user account ---
if not exist "%UBK%" goto machine
reg import "%UBK%" >> "%LOG%" 2>&1
reg query "%UKEY%" /v DisableCMD >nul 2>&1
if errorlevel 1 goto userfail
echo  Put back DisableCMD for your user account.
goto machine
:userfail
set "RESULT=FAIL"
echo  Could not put back DisableCMD for your user account.

rem --- The whole PC ---
:machine
if not exist "%MBK%" goto verify
reg import "%MBK%" >> "%LOG%" 2>&1
reg query "%MKEY%" /v DisableCMD >nul 2>&1
if errorlevel 1 goto machinefail
echo  Put back DisableCMD for the whole PC.
goto verify
:machinefail
set "RESULT=FAIL"
echo  Could not put back DisableCMD for the whole PC.

:verify
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is back as it was before the fix. The command prompt is blocked again.
if "%RESULT%"=="FAIL" echo  FAIL: the backup could not be put back. See undo-cmd-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
