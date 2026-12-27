@echo off
setlocal
title Fix: Defender 0x8050800C
rem ------------------------------------------------------------------
rem  Fixes failed definition updates of Microsoft Defender
rem  Antivirus: error 0x8050800C in Windows Security, or
rem  0x80070643 on the "Security Intelligence Update" in Windows
rem  Update.
rem  It uses Defender's own tool, MpCmdRun.exe:
rem    1. throws away the definition files downloaded last
rem       (Defender falls back to the set before them)
rem    2. downloads a fresh set from Microsoft
rem  Protection stays on the whole time. What the tool answered
rem  is written to defender-update-report.txt next to this file.
rem  Needs an internet connection. There is nothing to undo:
rem  fresh definitions are what Windows wants anyway.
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
set "REP=%~dp0defender-update-report.txt"
set "MP=%ProgramFiles%\Windows Defender\MpCmdRun.exe"
echo.
echo  This script throws away the last downloaded Defender definitions
echo  and downloads a fresh set. Protection stays on.
echo.
if "%AUTO%"=="0" pause
echo Defender update report %DATE% %TIME%> "%REP%"
if not exist "%MP%" echo MpCmdRun.exe not found>> "%REP%"
echo  1. Removing the last downloaded definitions...
"%MP%" -RemoveDefinitions -DynamicSignatures >> "%REP%" 2>&1
echo  2. Downloading fresh definitions (this can take a minute)...
"%MP%" -SignatureUpdate >> "%REP%" 2>&1
set "RC=%errorlevel%"
echo Result: %RC% (0 = updated)>> "%REP%"
echo.
if "%RC%"=="0" echo  PASS: Defender has fresh definitions.
if not "%RC%"=="0" echo  FAIL: the download did not work. See defender-update-report.txt.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
