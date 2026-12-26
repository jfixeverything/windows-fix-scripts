@echo off
setlocal
title Undo: Some settings are managed by your organization
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the Windows Update policy settings that fix.bat deleted,
rem  exactly as they were before the fix.
rem  It reads them from windowsupdate-policy-backup.reg next to this file.
rem  The message "Some settings are managed by your organization" comes
rem  back with them. If the backup file is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BK=%~dp0windowsupdate-policy-backup.reg"
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate"
if not exist "%BK%" goto nothing

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: put the Windows Update policy settings back as they were before the fix
echo.
echo  This script will:
echo    1. Put the policy key back from windowsupdate-policy-backup.reg
echo    2. Restart the Windows Update service
echo.
echo  Windows Update will follow those policy settings again, like before the fix.
echo.
if "%AUTO%"=="0" pause

reg import "%BK%" >nul 2>&1
net stop wuauserv /y >nul 2>&1
net start wuauserv >nul 2>&1

rem --- Check the result ---
set "RESULT=PASS"
reg query "%KEY%" >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the Windows Update policy settings are back. Close and reopen Settings.
if "%RESULT%"=="FAIL" echo  FAIL: the policy key could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo.
echo  NOTHING TO UNDO: windowsupdate-policy-backup.reg is not next to this file,
echo  so the fix did not delete anything from this folder. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
