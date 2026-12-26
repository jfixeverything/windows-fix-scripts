@echo off
setlocal
title Undo: Your system administrator has disabled Programs and Features
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the NoProgramsAndFeatures policy value that the fix
rem  removed, so Programs and Features is blocked again like before.
rem  It reads the backup that the fix saved next to itself:
rem  programs-policy-backup.reg (your user account) and
rem  programs-machine-before.txt (the whole PC). Changes nothing else.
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

set "UBAK=%~dp0programs-policy-backup.reg"
set "MBEF=%~dp0programs-machine-before.txt"
if exist "%UBAK%" goto havebackup
if exist "%MBEF%" goto havebackup
echo.
echo  NOTHING TO UNDO: no backup from the fix was found next to this file.
echo  The fix was not run from this folder, or it found nothing to remove.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebackup

rem --- Remember WHO started this file, the same way the fix does, so that
rem --- "current user" still means you after the administrator prompt.
if not defined SID for /f "tokens=2 delims=," %%i in ('whoami /user /fo csv /nh') do set "SID=%%~i"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID% /auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/sid %SID%' -Verb RunAs"
exit /b
:isadmin

set "UKEY=HKU\%SID%\Software\Microsoft\Windows\CurrentVersion\Policies\Programs"
set "MKEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Programs"

echo.
echo  Undo for the fix: "Your system administrator has disabled Programs and Features"
echo.
echo  This script will:
echo    1. Put back the policy key of your user account from programs-policy-backup.reg
echo    2. Put back the NoProgramsAndFeatures value for the whole PC, if the fix removed it there
echo.
echo  After this, Programs and Features is blocked again, like before the fix.
echo.
if "%AUTO%"=="0" pause
set "RESULT=PASS"

rem --- Step 1: your user account ---
if not exist "%UBAK%" goto machine
reg import "%UBAK%" >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
reg query "%UKEY%" /v NoProgramsAndFeatures >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
echo  Your user account: backup put back.

rem --- Step 2: the whole PC ---
:machine
if not exist "%MBEF%" goto verify
set "MTYPE="
set "MVAL="
for /f "tokens=1,2,3" %%a in ('findstr /i /c:"NoProgramsAndFeatures" "%MBEF%"') do if /i "%%a"=="NoProgramsAndFeatures" set "MTYPE=%%b" & set "MVAL=%%c"
if not defined MVAL goto verify
reg add "%MKEY%" /v NoProgramsAndFeatures /t %MTYPE% /d %MVAL% /f >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
reg query "%MKEY%" /v NoProgramsAndFeatures >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
echo  Whole PC: value put back.

:verify
rem --- The note for the whole PC is used up: the next run of the fix writes a fresh one ---
if "%RESULT%"=="PASS" if exist "%MBEF%" del /q "%MBEF%" >nul 2>&1
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is back as it was before the fix. Programs and Features is blocked again.
if "%RESULT%"=="FAIL" echo  FAIL: the backup could not be put back. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
