@echo off
setlocal
title Fix: Print Spooler service is not running
rem ------------------------------------------------------------------
rem  Sets the Print Spooler service back to Automatic, clears stuck
rem  print jobs, and starts the service.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-spooler-log.txt"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Fix: "The local print spooler service is not running"
echo.
echo  This script will:
echo    1. Set the Print Spooler service to start automatically
echo    2. Stop it and delete stuck print jobs (documents waiting to print are lost)
echo    3. Start the service again and check that it is running
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"

rem --- Save how the service was before the fix, so undo.bat can put it back ---
if exist "%~dp0spooler-before.txt" goto beforesaved
sc qc Spooler | find "START_TYPE" > "%~dp0spooler-before.txt"
sc query Spooler | find "STATE" >> "%~dp0spooler-before.txt"
:beforesaved
sc config Spooler start= auto >> "%LOG%" 2>&1
net stop Spooler /y >> "%LOG%" 2>&1
del /q /f "%SystemRoot%\System32\spool\PRINTERS\*.*" >> "%LOG%" 2>&1
net start Spooler >> "%LOG%" 2>&1

set "RESULT=FAIL"
sc query Spooler | find "RUNNING" >nul && set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: Print Spooler is running and set to Automatic.
if "%RESULT%"=="FAIL" echo  FAIL: the service did not start. See %LOG%
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
