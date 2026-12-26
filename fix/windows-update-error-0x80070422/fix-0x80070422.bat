@echo off
setlocal
title Fix: Windows Update error 0x80070422
rem ------------------------------------------------------------------
rem  Restores the default startup type of the four services Windows
rem  Update needs, then starts Windows Update.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-0x80070422-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: Windows Update error 0x80070422
echo.
echo  This script will set these services back to their Windows defaults:
echo    Windows Update (wuauserv)                      Manual
echo    Background Intelligent Transfer Service (BITS)  Manual
echo    Cryptographic Services (CryptSvc)               Automatic
echo    Windows Modules Installer (TrustedInstaller)    Manual
echo  and then start Windows Update.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
echo  Startup types before the fix: >> "%LOG%"
for %%S in (wuauserv BITS CryptSvc TrustedInstaller) do sc qc %%S | find "START_TYPE" >> "%LOG%"

rem --- For undo.bat: save how the services were before the fix (first run only) ---
if not exist "%~dp0wu-services-before.txt" (
  for %%S in (wuauserv BITS CryptSvc TrustedInstaller) do for /f "tokens=3" %%T in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%S" /v Start 2^>nul ^| find "REG_DWORD"') do >>"%~dp0wu-services-before.txt" echo %%S start %%T
  for %%S in (wuauserv BITS CryptSvc TrustedInstaller) do for /f "tokens=3" %%T in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%S" /v DelayedAutostart 2^>nul ^| find "REG_DWORD"') do >>"%~dp0wu-services-before.txt" echo %%S delayed %%T
  for %%S in (wuauserv CryptSvc) do sc query %%S | find "RUNNING" >nul && >>"%~dp0wu-services-before.txt" echo %%S running yes
)
sc config wuauserv start= demand >> "%LOG%" 2>&1
sc config BITS start= demand >> "%LOG%" 2>&1
sc config CryptSvc start= auto >> "%LOG%" 2>&1
sc config TrustedInstaller start= demand >> "%LOG%" 2>&1
net start CryptSvc >> "%LOG%" 2>&1
net start wuauserv >> "%LOG%" 2>&1

set "RESULT=PASS"
for %%S in (wuauserv BITS CryptSvc TrustedInstaller) do sc qc %%S | find "DISABLED" >nul && set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: the update services are enabled. Open Windows Update and click Check for updates.
if "%RESULT%"=="FAIL" echo  FAIL: a service is still disabled. See %LOG%
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
