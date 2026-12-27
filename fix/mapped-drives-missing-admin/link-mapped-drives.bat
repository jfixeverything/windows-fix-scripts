@echo off
setlocal
title Fix: Drives missing as admin
rem ------------------------------------------------------------------
rem  Fixes mapped network drives that are missing in programs
rem  started with "Run as administrator" and in an administrator
rem  command prompt.
rem  With User Account Control, Windows keeps two sign-ins for
rem  an administrator: a normal one and an elevated one. A drive
rem  mapped in one is not visible in the other.
rem  This script:
rem    1. notes the old value in linked-connections-backup.txt
rem       next to this file
rem    2. sets EnableLinkedConnections = 1, which shares mapped
rem       drives between the two sign-ins
rem  This is a setting documented by Microsoft. Restart the PC
rem  afterwards.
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
set "KEY=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v EnableLinkedConnections 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Mapped drives shared with programs run as administrator:
if "%OLD%"=="0x1" (echo    Switched on) else (echo    Switched off)
echo.
echo  This script will switch it on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0linked-connections-backup.txt" echo %OLD%>"%~dp0linked-connections-backup.txt"
reg add "%KEY%" /v EnableLinkedConnections /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: mapped drives are now shared with programs run as administrator.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed.
echo  Now restart the PC.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
