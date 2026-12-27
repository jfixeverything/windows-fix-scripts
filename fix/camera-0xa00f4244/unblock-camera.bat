@echo off
setlocal
title Fix: Camera error 0xA00F4244
rem ------------------------------------------------------------------
rem  Fixes "We can't find your camera" (error 0xA00F4244, or
rem  0xA00F4245 / 0xA00F4246 in some apps) when Windows itself is
rem  blocking the camera.
rem  A policy value, LetAppsAccessCamera, can force camera access
rem  off; the switch in Settings is then greyed out. Privacy and
rem  "anti-spy" tools set it.
rem  This script:
rem    1. saves the three places it touches to camera-backup-*.reg
rem       files next to this file
rem    2. removes the policy value LetAppsAccessCamera
rem    3. turns on "Camera access for this device" and "Allow apps
rem       to access your camera"
rem  It cannot repair a broken camera, a missing driver, or a
rem  camera switched off by a key or slider on the laptop.
rem  Do not run it on a PC managed by your company.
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
set "POL=HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy"
set "DEV=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam"
set "USR=HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam"
echo.
echo  Policy that blocks the camera:
reg query "%POL%" /v LetAppsAccessCamera 2>nul | find "REG_"
if errorlevel 1 echo    (not set)
echo.
echo  This script will remove that policy and turn camera access on.
echo.
if "%AUTO%"=="0" pause
if not exist "%~dp0camera-backup-policy.reg" reg export "%POL%" "%~dp0camera-backup-policy.reg" /y >nul 2>&1
if not exist "%~dp0camera-backup-device.reg" reg export "%DEV%" "%~dp0camera-backup-device.reg" /y >nul 2>&1
if not exist "%~dp0camera-backup-user.reg" reg export "%USR%" "%~dp0camera-backup-user.reg" /y >nul 2>&1
reg delete "%POL%" /v LetAppsAccessCamera /f >nul 2>&1
reg add "%DEV%" /v Value /t REG_SZ /d Allow /f >nul 2>&1
reg add "%USR%" /v Value /t REG_SZ /d Allow /f >nul 2>&1
set "RC=0"
reg query "%POL%" /v LetAppsAccessCamera >nul 2>&1 && set "RC=1"
reg query "%DEV%" /v Value 2>nul | find /i "Deny" >nul && set "RC=1"
echo.
if "%RC%"=="0" echo  PASS: Windows no longer blocks the camera.
if "%RC%"=="1" echo  FAIL: the camera block could not be removed.
echo  Now close the camera app and open it again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
