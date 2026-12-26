@echo off
setlocal
title Undo: Registry editing has been disabled by your administrator
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts back the DisableRegistryTools policy value that the fix file
rem  removed. It reads the old value from the small text files the fix
rem  saved next to itself: regedit-user-before.txt (your user account)
rem  and regedit-machine-before.txt (the whole PC, if it was set there).
rem  After this Registry Editor is blocked again, as before the fix.
rem  If neither file is here, it changes nothing.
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

set "UBK=%~dp0regedit-user-before.txt"
set "MBK=%~dp0regedit-machine-before.txt"

rem --- Without the saved values from the fix there is nothing to put back ---
if exist "%UBK%" goto havebackup
if exist "%MBK%" goto havebackup
echo.
echo  Undo: "Registry editing has been disabled by your administrator"
echo.
echo  NOTHING TO UNDO: no saved value was found next to this file.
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

set "UKEY=Registry::HKEY_USERS\%SID%\Software\Microsoft\Windows\CurrentVersion\Policies\System"
set "MKEY=Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
set "LOG=%~dp0undo-regedit-log.txt"

echo.
echo  Undo: "Registry editing has been disabled by your administrator"
echo.
echo  This script will put back what the fix removed:
if exist "%UBK%" echo    - the DisableRegistryTools value of your user account, from regedit-user-before.txt
if exist "%MBK%" echo    - the DisableRegistryTools value of the whole PC, from regedit-machine-before.txt
echo.
echo  After this Registry Editor is blocked again, as it was before the fix.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started for user %SID% > "%LOG%"
set "RESULT=PASS"

rem --- Your user account (PowerShell, because the policy also blocks reg.exe) ---
if not exist "%UBK%" goto machine
powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; $t = Get-Content -LiteralPath '%UBK%' -TotalCount 1; if ($t -notmatch '^\d+$') { 'the saved value is not a number'; exit 1 }; $v = [int]$t; if (-not (Test-Path '%UKEY%')) { New-Item -Path '%UKEY%' -Force | Out-Null }; Set-ItemProperty -Path '%UKEY%' -Name DisableRegistryTools -Value $v -Type DWord; if ((Get-ItemProperty -Path '%UKEY%' -Name DisableRegistryTools).DisableRegistryTools -ne $v) { exit 1 }" >> "%LOG%" 2>&1
if errorlevel 1 goto userfail
echo  Put back DisableRegistryTools for your user account.
goto machine
:userfail
set "RESULT=FAIL"
echo  Could not put back DisableRegistryTools for your user account.

rem --- The whole PC ---
:machine
if not exist "%MBK%" goto verify
powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; $t = Get-Content -LiteralPath '%MBK%' -TotalCount 1; if ($t -notmatch '^\d+$') { 'the saved value is not a number'; exit 1 }; $v = [int]$t; if (-not (Test-Path '%MKEY%')) { New-Item -Path '%MKEY%' -Force | Out-Null }; Set-ItemProperty -Path '%MKEY%' -Name DisableRegistryTools -Value $v -Type DWord; if ((Get-ItemProperty -Path '%MKEY%' -Name DisableRegistryTools).DisableRegistryTools -ne $v) { exit 1 }" >> "%LOG%" 2>&1
if errorlevel 1 goto machinefail
echo  Put back DisableRegistryTools for the whole PC.
goto verify
:machinefail
set "RESULT=FAIL"
echo  Could not put back DisableRegistryTools for the whole PC.

:verify
echo.
if "%RESULT%"=="PASS" echo  PASS: the policy is back as it was before the fix. Registry Editor is blocked again.
if "%RESULT%"=="FAIL" echo  FAIL: the old value could not be put back. See undo-regedit-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
