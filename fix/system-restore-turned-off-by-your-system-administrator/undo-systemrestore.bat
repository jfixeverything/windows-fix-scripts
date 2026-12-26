@echo off
setlocal
title Undo: System Restore is disabled by your system administrator
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the System Restore policy values (DisableSR,
rem  DisableConfig) that the fix removed, so System Restore is blocked
rem  again like before the fix.
rem  It reads the backup that the fix saved next to itself:
rem  systemrestore-policy-backup.reg. Changes nothing else.
rem  If that file is not there, it changes nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore"
set "BAK=%~dp0systemrestore-policy-backup.reg"

if not exist "%BAK%" goto nobackup
rem --- Which of the two values were set before the fix? ---
set "HADSR=0"
set "HADCFG=0"
type "%BAK%" | find /i "DisableSR" >nul && set "HADSR=1"
type "%BAK%" | find /i "DisableConfig" >nul && set "HADCFG=1"
if "%HADSR%%HADCFG%"=="00" goto notblocked

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo for the fix: "System Restore is disabled by your system administrator"
echo.
echo  This script will:
echo    1. Put back the System Restore policy key from systemrestore-policy-backup.reg
echo.
echo  After this, System Restore is blocked by policy again, like before the fix.
echo.
if "%AUTO%"=="0" pause

set "RESULT=PASS"
reg import "%BAK%" >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
if "%HADSR%"=="0" goto checkcfg
reg query "%KEY%" /v DisableSR >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
:checkcfg
if "%HADCFG%"=="0" goto report
reg query "%KEY%" /v DisableConfig >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"

:report
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is back as it was before the fix. System Restore is blocked again.
if "%RESULT%"=="FAIL" echo  FAIL: the backup could not be put back. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nobackup
echo.
echo  NOTHING TO UNDO: systemrestore-policy-backup.reg was not found next to this file.
echo  The fix was not run from this folder, or it found nothing to remove.
goto nothingend

:notblocked
echo.
echo  NOTHING TO UNDO: the backup shows that System Restore was not blocked
echo  by policy before the fix, so the fix did not change anything.

:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
