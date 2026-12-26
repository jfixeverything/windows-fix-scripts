@echo off
setlocal
title Take ownership of a folder
rem ------------------------------------------------------------------
rem  For a folder that answers "You don't currently have permission
rem  to access this folder" or "Access is denied", although the PC
rem  is yours: a folder from an old Windows, an old user account or
rem  another PC's disk.
rem  It does two things to that one folder and everything inside it:
rem    1. takeown : makes the Administrators group the owner
rem    2. icacls  : gives your account full control
rem  No file is changed, moved or deleted. Only who may open them.
rem  It refuses drive roots and the Windows, Program Files,
rem  ProgramData and Users folders: changing those breaks Windows.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = lab test with the demo folder.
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
set "DIR=C:\Old user files"
if "%AUTO%"=="1" goto go
echo.
echo  Which folder can you not open?
echo  Type or paste the full path, then press Enter.
echo.
set "DIR="
set /p "DIR=  Folder: "
:go
set "DIR=%DIR:"=%"
if "%DIR:~-1%"=="\" set "DIR=%DIR:~0,-1%"
set "RC=1"
echo.
if "%DIR%"=="" echo  FAIL: no folder given.& goto end
if "%DIR:~2%"=="" echo  FAIL: a whole drive is refused. Name one folder.& goto end
for %%P in ("%SystemRoot%" "%ProgramFiles%" "%ProgramFiles(x86)%" "%ProgramData%" "%SystemDrive%\Users") do if /i "%DIR%"=="%%~P" echo  FAIL: %DIR% is a Windows folder. Refused.& goto end
if not exist "%DIR%" echo  FAIL: that folder does not exist.& goto end

echo  Step 1 of 2: making Administrators the owner...
takeown /f "%DIR%" /a /r /d y >nul
echo  Step 2 of 2: giving %USERNAME% full control...
icacls "%DIR%" /grant "%USERNAME%":(OI)(CI)F /t /c /q >nul
echo.
dir "%DIR%" >nul 2>&1 && set "RC=0"
if "%RC%"=="0" echo  PASS: you can open "%DIR%" now.
if "%RC%"=="1" echo  FAIL: the folder still cannot be opened.
:end
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
