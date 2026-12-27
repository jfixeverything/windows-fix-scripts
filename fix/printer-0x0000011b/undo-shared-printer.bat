@echo off
setlocal
title Undo: Printer error 0x0000011b
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the strict printer sharing setting back, the way it was
rem  before the fix, and restarts the Print Spooler. It reads the
rem  note the fix saved next to itself: printer-rpc-backup.txt.
rem  If that file is not there, it changes nothing.
rem  Run it once both PCs are fully updated.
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
set "BAK=%~dp0printer-rpc-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if "%OLD%"=="0x0" goto nobackup
echo.
echo  This script will put the strict printer sharing setting back.
echo.
if "%AUTO%"=="0" pause
if "%OLD%"=="ABSENT" (reg delete "%KEY%" /v RpcAuthnLevelPrivacyEnabled /f >nul 2>&1) else (reg add "%KEY%" /v RpcAuthnLevelPrivacyEnabled /t REG_DWORD /d %OLD% /f >nul)
set "RC=%errorlevel%"
net stop spooler /y >nul 2>&1
net start spooler >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the setting is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the setting was already relaxed before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
