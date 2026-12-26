@echo off
setlocal
title Fix: The Audio Service is not running
rem ------------------------------------------------------------------
rem  Sets Windows Audio and Windows Audio Endpoint Builder back to
rem  Automatic and starts them. Changes nothing else.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-audio-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "The Audio Service is not running"
echo.
echo  This script will:
echo    1. Set Windows Audio Endpoint Builder to Automatic and start it
echo    2. Set Windows Audio to Automatic and start it
echo    3. Check that both are running
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
for %%S in (AudioEndpointBuilder Audiosrv) do sc qc %%S | find "START_TYPE" >> "%LOG%"

rem --- For undo.bat: save how the services were before the fix (first run only) ---
if not exist "%~dp0audio-services-before.txt" (
  for %%S in (AudioEndpointBuilder Audiosrv) do for /f "tokens=3" %%T in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%S" /v Start 2^>nul ^| find "REG_DWORD"') do >>"%~dp0audio-services-before.txt" echo %%S start %%T
  for %%S in (AudioEndpointBuilder Audiosrv) do for /f "tokens=3" %%T in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%S" /v DelayedAutostart 2^>nul ^| find "REG_DWORD"') do >>"%~dp0audio-services-before.txt" echo %%S delayed %%T
  for %%S in (AudioEndpointBuilder Audiosrv) do sc query %%S | find "RUNNING" >nul && >>"%~dp0audio-services-before.txt" echo %%S running yes
)
sc config AudioEndpointBuilder start= auto >> "%LOG%" 2>&1
sc config Audiosrv start= auto >> "%LOG%" 2>&1
net start AudioEndpointBuilder >> "%LOG%" 2>&1
net start Audiosrv >> "%LOG%" 2>&1

set "RESULT=PASS"
sc query AudioEndpointBuilder | find "RUNNING" >nul || set "RESULT=FAIL"
sc query Audiosrv | find "RUNNING" >nul || set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: Windows Audio is running and set to Automatic.
if "%RESULT%"=="FAIL" echo  FAIL: a service did not start. See fix-audio-log.txt next to this file.
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
