@echo off
setlocal
title Fix: Feature error 0x800F0954
rem ------------------------------------------------------------------
rem  Fixes error 0x800F0954 when you add an optional Windows
rem  feature: .NET Framework 3.5, RSAT tools, a language pack.
rem  It happens on PCs that get their updates from a company
rem  update server (WSUS). That server does not carry optional
rem  features, so the download fails.
rem  This script sets one Windows policy value:
rem    "Download repair content and optional features directly
rem     from Windows Update"  (RepairContentServerSource = 2)
rem  and restarts the Windows Update service.
rem  Normal updates still come from the company server.
rem  The old value is noted in feature-source-backup.txt next to
rem  this file, so undo.bat can put it back.
rem  On a work PC, ask your administrator before you run it.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Servicing"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v RepairContentServerSource 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Company update server in use:
reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v UseWUServer 2>nul | find "0x1" >nul
if errorlevel 1 (echo    no) else (echo    yes)
echo  Optional features from Windows Update:
if "%OLD%"=="0x2" (echo    allowed) else (echo    not allowed)
echo.
echo  This script will allow optional features to come from Windows Update.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0feature-source-backup.txt" echo %OLD%>"%~dp0feature-source-backup.txt"
reg add "%KEY%" /v RepairContentServerSource /t REG_DWORD /d 2 /f >nul
set "RC=%errorlevel%"
net stop wuauserv /y >nul 2>&1
net start wuauserv >nul 2>&1
echo.
if "%RC%"=="0" echo  PASS: optional features now come straight from Windows Update.
if not "%RC%"=="0" echo  FAIL: the policy value could not be set.
echo  Now install the feature again. The PC must be online.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
