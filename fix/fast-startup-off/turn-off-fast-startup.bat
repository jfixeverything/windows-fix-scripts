@echo off
setlocal
title Fix: Fast Startup
rem ------------------------------------------------------------------
rem  Switches Fast Startup off.
rem  With Fast Startup, "Shut down" does not close Windows
rem  completely: it saves the Windows core to disk and loads it
rem  again at the next start. Problems in drivers survive that,
rem  the uptime never resets, and another operating system finds
rem  the Windows drive locked.
rem  This script:
rem    1. notes the old value in fast-startup-backup.txt next to
rem       this file
rem    2. sets HiberbootEnabled = 0
rem  Starting the PC takes a few seconds longer afterwards.
rem  Hibernate and Sleep keep working.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power"
set "OLD=0x1"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v HiberbootEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Fast Startup:
if "%OLD%"=="0x0" (echo    Switched off) else (echo    Switched on)
echo.
echo  This script will switch it off. "Shut down" is then a real shutdown.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0fast-startup-backup.txt" echo %OLD%>"%~dp0fast-startup-backup.txt"
reg add "%KEY%" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: Fast Startup is switched off.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  From the next shutdown on, Windows closes completely.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
