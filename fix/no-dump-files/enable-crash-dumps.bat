@echo off
setlocal
title Fix: No dump files
rem ------------------------------------------------------------------
rem  Fixes missing crash dumps: after a blue screen there is no
rem  file in C:\Windows\Minidump and no C:\Windows\MEMORY.DMP.
rem  Writing dumps is switched off (CrashDumpEnabled = 0).
rem  This script:
rem    1. notes the old value in crash-dump-backup.txt next to
rem       this file
rem    2. sets CrashDumpEnabled = 7, "Automatic memory dump",
rem       which is the Windows default
rem  Restart the PC afterwards. The next blue screen writes a
rem  dump file.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\CrashControl"
set "OLD=0x7"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v CrashDumpEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Write a dump file after a blue screen:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will set it to "Automatic memory dump", the Windows default.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0crash-dump-backup.txt" echo %OLD%>"%~dp0crash-dump-backup.txt"
reg add "%KEY%" /v CrashDumpEnabled /t REG_DWORD /d 7 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Windows writes a dump file after the next blue screen.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now restart the PC.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
