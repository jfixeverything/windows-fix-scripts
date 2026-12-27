@echo off
setlocal
title Fix: Delivery Optimization
rem ------------------------------------------------------------------
rem  Stops Windows sharing updates with other PCs (Delivery
rem  Optimization), which uses your upload and download.
rem  This script:
rem    1. notes the old value in update-sharing-backup.txt next
rem       to this file
rem    2. sets the policy DODownloadMode = 0: updates come from
rem       Microsoft only, nothing is shared with other PCs
rem  Updates keep working as before. Because it is a policy, the
rem  Delivery Optimization page in Settings then says that some
rem  settings are managed by your organization. That is this
rem  setting; undo.bat removes it again.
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
set "KEY=HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v DODownloadMode 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Sharing updates with other PCs:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off. Updates then come from Microsoft only.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0update-sharing-backup.txt" echo %OLD%>"%~dp0update-sharing-backup.txt"
reg add "%KEY%" /v DODownloadMode /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows no longer shares updates with other PCs.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
