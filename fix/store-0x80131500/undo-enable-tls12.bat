@echo off
setlocal
title Undo: Store error 0x80131500
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the protocol setting of Internet Options back the way
rem  it was before the fix. It reads the note the fix saved next
rem  to itself: tls-setting-backup.txt.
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
set "BAK=%~dp0tls-setting-backup.txt"
if not exist "%BAK%" goto nobackup
set /p OLD=<"%BAK%"
echo.
echo  This script will put the old protocol setting back.
echo  If TLS 1.2 was off before, the Store will stop loading again.
echo.
if "%AUTO%"=="0" pause
if "%OLD%"=="ABSENT" (reg delete "%KEY%" /v SecureProtocols /f >nul 2>&1) else (reg add "%KEY%" /v SecureProtocols /t REG_DWORD /d %OLD% /f >nul)
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" del "%BAK%" & echo  PASS: the setting is back as it was before the fix.
if not "%RC%"=="0" echo  FAIL: the setting could not be put back.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%

:nobackup
echo.
echo  NOTHING TO UNDO: the fix was not run from this folder.
echo.
if "%AUTO%"=="0" pause
exit /b 0
