@echo off
setlocal
title Fix: running scripts is disabled on this system
rem ------------------------------------------------------------------
rem  Lets PowerShell run scripts for YOUR user account only, by setting
rem  the execution policy for CurrentUser to RemoteSigned:
rem    - scripts you wrote on this PC run
rem    - scripts downloaded from the internet must be signed or unblocked
rem  No administrator rights needed. Nothing changes for other users.
rem  To undo:  Set-ExecutionPolicy -Scope CurrentUser Undefined
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-ps-scripts-log.txt"

echo.
echo  Fix: "... cannot be loaded because running scripts is disabled on this system"
echo.
echo  Your current PowerShell execution policy:
powershell -NoProfile -Command "Get-ExecutionPolicy -List | Format-Table -AutoSize | Out-String"
echo  This script will:
echo    1. Set the policy for the CurrentUser scope to RemoteSigned
echo    2. Check which policy is in effect afterwards
echo.
echo  This lowers a safety setting. Only run scripts that you trust.
echo  To undo:  Set-ExecutionPolicy -Scope CurrentUser Undefined
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
powershell -NoProfile -Command "Get-ExecutionPolicy -List | Out-String" >> "%LOG%" 2>&1

rem --- Save the old CurrentUser policy next to this file, so the undo file can put it back.
rem --- Skipped when it is RemoteSigned already: then this file changes nothing.
powershell -NoProfile -Command "$p = [string](Get-ExecutionPolicy -Scope CurrentUser); if ($p -ne 'RemoteSigned') { Set-Content -LiteralPath '%~dp0ps-scripts-before.txt' -Value $p }" >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force" >> "%LOG%" 2>&1

set "RESULT=PASS"
powershell -NoProfile -Command "if ('Restricted','AllSigned' -contains [string](Get-ExecutionPolicy)) { exit 1 } else { exit 0 }"
if errorlevel 1 set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: PowerShell will now run your local scripts. Open a new PowerShell window.
if "%RESULT%"=="FAIL" echo  FAIL: a Group Policy on this PC overrides the setting. Ask your administrator.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
