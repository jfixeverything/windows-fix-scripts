@echo off
setlocal
title Fix: Printer error 0x0000011b
rem ------------------------------------------------------------------
rem  Fixes error 0x0000011b, "Windows cannot connect to the
rem  printer", when another PC adds a printer that THIS PC shares.
rem  RUN IT ON THE PC THAT SHARES THE PRINTER, not on the PC that
rem  shows the error.
rem  A Windows security update made printer sharing stricter. If
rem  the two PCs are not on the same update level, the connection
rem  is refused. The clean fix is to install all Windows updates
rem  on both PCs. Try that first.
rem  This script is the workaround. It:
rem    1. sets RpcAuthnLevelPrivacyEnabled to 0
rem    2. restarts the Print Spooler
rem  WARNING: this switches off a protection for printer sharing
rem  (against attacks from other devices on your network). Use it
rem  only on a home or small office network that you trust, and
rem  run undo.bat once both PCs are fully updated.
rem  The old value is noted in printer-rpc-backup.txt next to this
rem  file, so undo.bat can put it back.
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
set "KEY=HKLM\SYSTEM\CurrentControlSet\Control\Print"
set "OLD=ABSENT"
for /f "tokens=3" %%A in ('reg query "%KEY%" /v RpcAuthnLevelPrivacyEnabled 2^>nul ^| find "REG_DWORD"') do set "OLD=%%A"
echo.
echo  Run this on the PC that SHARES the printer.
echo.
echo  Strict printer sharing setting right now:
if "%OLD%"=="0x0" (echo    relaxed) else (echo    strict)
echo.
echo  This script will relax it and restart the Print Spooler.
echo  WARNING: that lowers the protection of printer sharing on this PC.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0printer-rpc-backup.txt" echo %OLD%>"%~dp0printer-rpc-backup.txt"
reg add "%KEY%" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d 0 /f >nul
set "RC=%errorlevel%"
net stop spooler /y >nul 2>&1
net start spooler >nul 2>&1
sc query spooler | find "RUNNING" >nul || set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: the setting is relaxed and the spooler is running.
if not "%RC%"=="0" echo  FAIL: the setting could not be changed, or the spooler did not start.
echo  Now add the shared printer again on the other PC.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
