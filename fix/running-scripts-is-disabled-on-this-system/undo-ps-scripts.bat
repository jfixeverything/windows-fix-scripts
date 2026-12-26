@echo off
setlocal
title Undo: running scripts is disabled on this system
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the PowerShell execution policy for YOUR user account back to
rem  what it was before the fix file changed it to RemoteSigned.
rem  It reads the old setting from ps-scripts-before.txt, which the fix
rem  saved next to itself. If that file is not here, it changes nothing.
rem  No administrator rights needed. Nothing changes for other users.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BF=%~dp0ps-scripts-before.txt"
set "LOG=%~dp0undo-ps-scripts-log.txt"

echo.
echo  Undo: "... cannot be loaded because running scripts is disabled on this system"
echo.

rem --- Without the saved setting from the fix there is nothing to put back ---
if exist "%BF%" goto havefile
echo  NOTHING TO UNDO: ps-scripts-before.txt was not found next to this file.
echo  The fix was not run from this folder, or it had nothing to change.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile

rem --- Read the old setting and make sure it is one PowerShell knows ---
set "OLD="
set /p OLD=<"%BF%"
set "KNOWN=0"
for %%p in (Undefined Restricted AllSigned RemoteSigned Unrestricted Bypass) do if /i "%OLD%"=="%%p" set "KNOWN=1"
if "%KNOWN%"=="1" goto oldok
echo  FAIL: ps-scripts-before.txt does not hold a setting this file knows.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 1
:oldok

echo  Your current PowerShell execution policy:
powershell -NoProfile -Command "Get-ExecutionPolicy -List | Format-Table -AutoSize | Out-String"
echo  This script will:
echo    1. Set the policy for the CurrentUser scope back to %OLD%
echo       (that is what it was before the fix)
echo    2. Check that it is set
echo.
if /i "%OLD%"=="Restricted" echo  After this PowerShell refuses to run scripts again, as before the fix.
if /i "%OLD%"=="Undefined" echo  Undefined means: no setting of your own, Windows uses its default.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started, putting back %OLD% > "%LOG%"

powershell -NoProfile -Command "Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy %OLD% -Force" >> "%LOG%" 2>&1

rem --- Check the result ---
set "NOW=?"
for /f "delims=" %%p in ('powershell -NoProfile -Command "Get-ExecutionPolicy -Scope CurrentUser"') do set "NOW=%%p"
set "RESULT=FAIL"
if /i "%NOW%"=="%OLD%" set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy for your user account is %OLD% again, as before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the policy is %NOW%, not %OLD%. See undo-ps-scripts-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
