@echo off
setlocal
title Undo: could not start the repair service
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Sets the Windows Modules Installer service (TrustedInstaller)
rem  back to the start type it had before the fix, for example Disabled.
rem  It reads that from repair-service-before.txt, which the fix saved
rem  next to itself. If that file is not there, it changes nothing.
rem  It does not stop the service if it is running: Windows stops it
rem  by itself when it has nothing to do.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BEFORE=%~dp0repair-service-before.txt"

if not exist "%BEFORE%" goto nobefore
rem --- The saved line looks like:  START_TYPE : 4   DISABLED ---
set "OLD="
for /f "usebackq tokens=3" %%a in ("%BEFORE%") do set "OLD=%%a"
set "START="
set "WORD="
if "%OLD%"=="2" set "START=auto"
if "%OLD%"=="2" set "WORD=Automatic"
if "%OLD%"=="4" set "START=disabled"
if "%OLD%"=="4" set "WORD=Disabled"
if "%OLD%"=="2" find /i "DELAYED" "%BEFORE%" >nul && set "START=delayed-auto"
if "%OLD%"=="3" goto wasmanual
if not defined START goto unreadable

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo for the fix: "Windows Resource Protection could not start the repair service"
echo.
echo  Windows Modules Installer service right now:
sc qc TrustedInstaller | find "START_TYPE"
echo.
echo  This script will:
echo    1. Set the Windows Modules Installer service back to %WORD%,
echo       as it was before the fix
echo.
echo  If that was Disabled, sfc /scannow and Windows Update will fail again.
echo.
if "%AUTO%"=="0" pause

sc config TrustedInstaller start= %START% >nul 2>&1
set "NOW="
for /f "tokens=3" %%a in ('sc qc TrustedInstaller ^| find "START_TYPE"') do set "NOW=%%a"
echo.
if not "%NOW%"=="%OLD%" goto failed
rem --- Used up: the next run of the fix saves a fresh one ---
del /q "%BEFORE%" >nul 2>&1
echo  PASS: the service is set to %WORD% again, as it was before the fix.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:failed
echo  FAIL: the start type could not be changed. Nothing else was changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

:unreadable
echo.
echo  FAIL: repair-service-before.txt could not be read, so the old setting
echo  is not known. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 1

:nobefore
echo.
echo  NOTHING TO UNDO: repair-service-before.txt was not found next to this file.
echo  The fix was not run from this folder, or it was already undone.
goto nothingend

:wasmanual
del /q "%BEFORE%" >nul 2>&1
echo.
echo  NOTHING TO UNDO: the service was already set to Manual before the fix,
echo  so the fix did not change that setting.

:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0
