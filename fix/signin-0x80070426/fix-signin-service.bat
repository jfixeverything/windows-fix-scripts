@echo off
setlocal
title Fix: Sign-in error 0x80070426
rem ------------------------------------------------------------------
rem  Fixes error 0x80070426, "The service has not been started",
rem  when you sign in with a Microsoft account, open the Microsoft
rem  Store, or sync Mail and Calendar.
rem  Those all need one service: the Microsoft Account Sign-in
rem  Assistant (wlidsvc). "Privacy" and tune-up tools disable it.
rem  This script sets it back to Manual, the Windows default, and
rem  starts it. The old setting is noted in
rem  signin-service-backup.txt next to this file, for undo.bat.
rem  It changes nothing else.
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
set "OLD=OTHER"
sc qc wlidsvc | find "DISABLED" >nul && set "OLD=DISABLED"
echo.
echo  Microsoft Account Sign-in Assistant right now:
for /f "tokens=2 delims=:" %%A in ('sc qc wlidsvc ^| find "START_TYPE"') do echo    Startup type :%%A
for /f "tokens=2 delims=:" %%A in ('sc query wlidsvc ^| find "STATE"') do echo    State        :%%A
echo.
echo  This script will set it to Manual and start it.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0signin-service-backup.txt" echo %OLD%>"%~dp0signin-service-backup.txt"
sc config wlidsvc start= demand >nul
net start wlidsvc >nul 2>&1
set "RC=0"
sc qc wlidsvc | find "DISABLED" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the sign-in service is switched on again.
if "%RC%"=="1" echo  FAIL: the service is still disabled.
echo  Now sign in, or open the Store, again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
