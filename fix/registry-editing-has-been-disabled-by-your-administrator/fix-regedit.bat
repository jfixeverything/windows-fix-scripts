@echo off
setlocal
title Fix: Registry editing has been disabled by your administrator
rem ------------------------------------------------------------------
rem  Removes the DisableRegistryTools policy value that blocks Registry
rem  Editor. Changes nothing else. The old value is written to a log
rem  next to this file.
rem  The same policy also blocks reg.exe, so this file uses PowerShell.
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

rem --- Remember WHO started this file. Windows only lets administrators
rem --- change the Policies key, and if you approve the admin prompt with a
rem --- different account, "current user" would point at the wrong person.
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
set "LOG=%~dp0fix-regedit-log.txt"

echo.
echo  Fix: "Registry editing has been disabled by your administrator"
echo.
echo  This script will:
echo    1. Write the current policy value to a log next to this file
echo    2. Remove the DisableRegistryTools value for your user account
echo    3. Remove it for the whole PC too, if it is set there
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started for user %SID% > "%LOG%"

rem --- Save the old values next to this file first, so the undo file can put them back ---
powershell -NoProfile -Command "$v = (Get-ItemProperty -Path '%UKEY%' -Name DisableRegistryTools -ErrorAction SilentlyContinue).DisableRegistryTools; if ($null -ne $v) { Set-Content -LiteralPath '%~dp0regedit-user-before.txt' -Value $v }; $v = (Get-ItemProperty -Path '%MKEY%' -Name DisableRegistryTools -ErrorAction SilentlyContinue).DisableRegistryTools; if ($null -ne $v) { Set-Content -LiteralPath '%~dp0regedit-machine-before.txt' -Value $v }" >nul 2>&1
powershell -NoProfile -Command "foreach ($k in '%UKEY%','%MKEY%') { $v = (Get-ItemProperty -Path $k -Name DisableRegistryTools -ErrorAction SilentlyContinue).DisableRegistryTools; if ($null -ne $v) { Write-Output (' Found DisableRegistryTools = ' + $v + ' in ' + $k.Substring(10)); Remove-ItemProperty -Path $k -Name DisableRegistryTools -Force; Write-Output ' Removed.' } else { Write-Output (' Not set in ' + $k.Substring(10)) } }" > "%TEMP%\fix-regedit-out.txt" 2>&1
type "%TEMP%\fix-regedit-out.txt"
type "%TEMP%\fix-regedit-out.txt" >> "%LOG%"
del "%TEMP%\fix-regedit-out.txt" >nul 2>&1

rem --- Check the result ---
set "RESULT=FAIL"
powershell -NoProfile -Command "$bad = $false; foreach ($k in '%UKEY%','%MKEY%') { if ($null -ne (Get-ItemProperty -Path $k -Name DisableRegistryTools -ErrorAction SilentlyContinue)) { $bad = $true } }; if ($bad) { exit 1 } else { exit 0 }"
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: Registry Editor is enabled again. Press Win+R and type regedit.
if "%RESULT%"=="FAIL" echo  FAIL: the value is still there. See fix-regedit-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
