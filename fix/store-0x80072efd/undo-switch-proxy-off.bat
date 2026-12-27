@echo off
setlocal
title Undo: Store error 0x80072EFD
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches the proxy back on, if it was on before the fix. It
rem  reads the note the fix saved next to itself:
rem  proxy-setting-backup.txt.
rem  If that file is not there, it changes nothing.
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
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings"
set "BAK=%~dp0proxy-setting-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
if not "%OLD%"=="0x1" goto nobackup
echo.
echo  This script will switch the proxy server back on.
echo  If that proxy no longer exists, the Store will stop connecting again.
echo.
if "%AUTO%"=="0" pause
reg add "%KEY%" /v ProxyEnable /t REG_DWORD /d 1 /f >nul
set "RC=%errorlevel%"
reg delete "%KEY%\Connections" /v DefaultConnectionSettings /f >nul 2>&1
reg delete "%KEY%\Connections" /v SavedLegacySettings /f >nul 2>&1
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the proxy is switched on again, as before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the proxy was already off before the fix, or the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
