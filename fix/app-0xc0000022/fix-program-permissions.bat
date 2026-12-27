@echo off
setlocal
title Fix: Program error 0xc0000022
rem ------------------------------------------------------------------
rem  Fixes error 0xc0000022, "The application was unable to start
rem  correctly", also shown as "Access is denied", for ONE program
rem  whose file permissions were changed.
rem  This script asks for the full path of the program file, then:
rem    1. saves the current permissions of that file to
rem       program-permissions-backup.txt next to this file
rem    2. puts the standard permissions back on that file
rem  It changes no other file.
rem  If Windows or your antivirus blocked the program on purpose
rem  (a virus warning), do not use this: the block is not a
rem  permissions problem.
rem  Usage: double-click.   /auto = no questions, test program.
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
set "APP=C:\Apps\Tool\mytool.exe"
echo.
echo  This script puts the standard permissions back on ONE program file.
echo.
if "%AUTO%"=="0" set /p APP= Type or paste the full path of the program and press Enter: 
set "APP=%APP:"=%"
if not exist "%APP%" (echo  That file was not found. Nothing changed. & set "RC=1" & goto report)
for %%F in ("%APP%") do set "DIR=%%~dpF."
if not exist "%~dp0program-permissions-backup.txt" (icacls "%APP%" /save "%~dp0program-permissions-backup.txt" /q >nul & echo %DIR%>"%~dp0program-permissions-folder.txt")
icacls "%APP%" /reset /q >nul
set "RC=0"
icacls "%APP%" | find "DENY" >nul && set "RC=1"
:report
echo.
if "%RC%"=="0" echo  PASS: the program file has its standard permissions again.
if "%RC%"=="1" echo  FAIL: the permissions were not changed.
echo  Now start the program again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
