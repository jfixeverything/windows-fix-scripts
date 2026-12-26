@echo off
setlocal
title Undo: snap-in has been restricted by policy
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the RestrictToPermittedSnapins policy value that the fix
rem  file removed. It reads the backup the fix saved next to itself:
rem  mmc-policy-backup.reg.
rem  After this Device Manager, Services, Disk Management and the other
rem  management consoles are blocked again, as before the fix.
rem  If the backup file is not here, it changes nothing.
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

set "UBK=%~dp0mmc-policy-backup.reg"

rem --- Without a backup from the fix there is nothing to put back ---
if exist "%UBK%" goto havebackup
echo.
echo  Undo: "The snap-in below ... has been restricted by policy"
echo.
echo  NOTHING TO UNDO: mmc-policy-backup.reg was not found next to this file.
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

set "UKEY=HKU\%SID%\Software\Policies\Microsoft\MMC"
set "LOG=%~dp0undo-mmc-log.txt"

echo.
echo  Undo: "The snap-in below ... has been restricted by policy"
echo.
echo  This script will put back what the fix removed:
echo    - the policy key of your user account, from mmc-policy-backup.reg
echo.
echo  After this the management consoles (Device Manager, Services,
echo  Disk Management) are blocked again, as they were before the fix.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started for user %SID% > "%LOG%"

reg import "%UBK%" >> "%LOG%" 2>&1

rem --- Check the result ---
set "RESULT=FAIL"
reg query "%UKEY%" /v RestrictToPermittedSnapins >nul 2>&1
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is back as it was before the fix. The management consoles are blocked again.
if "%RESULT%"=="FAIL" echo  FAIL: the backup could not be put back. See undo-mmc-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
