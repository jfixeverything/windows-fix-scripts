@echo off
setlocal
title Back up drivers
rem ------------------------------------------------------------------
rem  Copies every driver that did not come with Windows itself (network,
rem  graphics, sound, chipset, printer...) into a folder on the desktop
rem  named Drivers-backup. Do this before you reinstall Windows, then
rem  copy the folder to a USB stick or another drive.
rem  It uses the Windows tool DISM. It only copies; no driver is
rem  changed or removed.
rem  A note in the folder explains how to put the drivers back.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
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
set "DEST=%USERPROFILE%\Desktop\Drivers-backup"
set "RESULT=FAIL"
echo.
echo  Back up the drivers of this PC
echo  To: %DEST%
echo.
if not exist "%DEST%" mkdir "%DEST%"

rem --- DISM copies each driver package into its own subfolder ---
dism /online /export-driver /destination:"%DEST%"
set "DISMRC=%errorlevel%"

set "COUNT=0"
for /f %%c in ('dir /b /ad "%DEST%" 2^>nul ^| find /c /v ""') do set "COUNT=%%c"
set "SIZE=?"
for /f %%s in ('powershell -NoProfile -Command "[math]::Round((Get-ChildItem -LiteralPath $env:DEST -Recurse -File | Measure-Object Length -Sum).Sum / 1MB)"') do set "SIZE=%%s"

rem --- A note on how to put them back ---
(
echo Drivers of %COMPUTERNAME%, saved on %DATE%
echo.
echo To put them back after you reinstalled Windows:
echo.
echo One device at a time: open Device Manager, right-click the device with
echo the yellow mark, choose Update driver, then Browse my computer, point
echo to this folder and leave "Include subfolders" ticked.
echo.
echo All at once: open Command Prompt as administrator and type
echo     pnputil /add-driver "X:\Drivers-backup\*.inf" /subdirs /install
echo with the real path of this folder in place of X:\Drivers-backup.
) > "%DEST%\HOW-TO-RESTORE.txt"

if "%DISMRC%"=="0" if not "%COUNT%"=="0" set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: %COUNT% driver packages saved, %SIZE% MB. Now copy the folder to a USB stick.
if "%RESULT%"=="FAIL" echo  FAIL: the drivers could not be saved. See the lines above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
