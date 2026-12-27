@echo off
setlocal
title Fix: Program error 0xc0000142
rem ------------------------------------------------------------------
rem  Fixes error 0xc0000142, "The application was unable to start
rem  correctly", when a leftover AppInit_DLLs entry is the cause.
rem  That entry tells Windows to load an extra DLL file into
rem  every program that starts. Old security tools, screen tools
rem  and some malware use it. If the DLL is gone or broken,
rem  programs fail to start.
rem  This script:
rem    1. saves the two registry keys it touches to
rem       appinit-backup-64.reg and appinit-backup-32.reg next to
rem       this file
rem    2. empties AppInit_DLLs and sets LoadAppInit_DLLs to 0,
rem       for 64-bit and 32-bit programs
rem  It deletes no files. If a program you still use needs its
rem  entry, undo.bat puts it back.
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
set "K64=HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows"
set "K32=HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows NT\CurrentVersion\Windows"
echo.
echo  DLL files loaded into every program (AppInit_DLLs):
reg query "%K64%" /v AppInit_DLLs | find "REG_SZ"
reg query "%K32%" /v AppInit_DLLs 2>nul | find "REG_SZ"
echo.
echo  This script will empty those entries. It deletes no files.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0appinit-backup-64.reg" reg export "%K64%" "%~dp0appinit-backup-64.reg" /y >nul
if not exist "%~dp0appinit-backup-32.reg" reg export "%K32%" "%~dp0appinit-backup-32.reg" /y >nul 2>&1
set "RC=0"
reg add "%K64%" /v AppInit_DLLs /t REG_SZ /d "" /f >nul || set "RC=1"
reg add "%K64%" /v LoadAppInit_DLLs /t REG_DWORD /d 0 /f >nul || set "RC=1"
reg query "%K32%" >nul 2>&1 && (reg add "%K32%" /v AppInit_DLLs /t REG_SZ /d "" /f >nul & reg add "%K32%" /v LoadAppInit_DLLs /t REG_DWORD /d 0 /f >nul)
echo.
if "%RC%"=="0" echo  PASS: no extra DLL is loaded into programs any more.
if "%RC%"=="1" echo  FAIL: the entries could not be changed.
echo  Now restart the PC and start the program again.
echo  Restart needed: yes
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
