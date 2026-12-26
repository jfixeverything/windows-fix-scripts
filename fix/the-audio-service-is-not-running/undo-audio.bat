@echo off
setlocal
title Undo: The Audio Service is not running
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the startup type of Windows Audio and Windows Audio Endpoint
rem  Builder back to what it was before the fix (for example
rem  Disabled), and stops them again if they were not running before
rem  the fix. The PC can be without sound again after this.
rem  It reads the old values from audio-services-before.txt, which the
rem  fix saved next to itself. If that file is not there, it changes
rem  nothing.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BEFORE=%~dp0audio-services-before.txt"
set "LOG=%~dp0undo-audio-log.txt"
set "SVCKEY=HKLM\SYSTEM\CurrentControlSet\Services"

rem --- Without the saved values there is nothing this file may change ---
if exist "%BEFORE%" goto havefile
echo.
echo  NOTHING TO UNDO: audio-services-before.txt is not next to this file.
echo  The fix was not run from this folder, or it was already undone.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin

echo.
echo  Undo: The Audio Service is not running
echo.
echo  This script will set these services back to the startup type they
echo  had before the fix (2 = Automatic, 3 = Manual, 4 = Disabled):
for /f "usebackq tokens=1,2,3" %%a in ("%BEFORE%") do if /i "%%b"=="start" echo    %%a   %%c
echo  and stop the audio services again if they were not running before the fix.
echo  The PC can be without sound again after this.
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] undo started > "%LOG%"

rem --- Put the startup types back ---
for /f "usebackq tokens=1,2,3" %%a in ("%BEFORE%") do if /i "%%b"=="start" call :setstart %%a %%c
for /f "usebackq tokens=1,2,3" %%a in ("%BEFORE%") do if /i "%%b"=="delayed" if /i "%%c"=="0x1" call :setdelayed %%a

rem --- Stop what the fix started, if it was not running before ---
for %%S in (Audiosrv AudioEndpointBuilder) do call :stopagain %%S

rem --- Check the result ---
set "RESULT=PASS"
for /f "usebackq tokens=1,2,3" %%a in ("%BEFORE%") do if /i "%%b"=="start" call :check %%a %%c
echo.
if "%RESULT%"=="PASS" echo  PASS: the fix is undone. The services are set as they were before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: a service could not be set back. See %LOG%
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
rem  (the saved values are used up; rename the file so a second run does nothing)
if "%RESULT%"=="PASS" move /y "%BEFORE%" "%BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

rem ==================================================================
rem  Helpers. %1 = service name, %2 = saved startup type.
rem ==================================================================
:known
set "OK=0"
for %%S in (AudioEndpointBuilder Audiosrv) do if /i "%~1"=="%%S" set "OK=1"
goto :eof

:setstart
call :known %~1
if "%OK%"=="0" goto :eof
set "MODE="
if /i "%~2"=="0x2" set "MODE=auto"
if /i "%~2"=="0x3" set "MODE=demand"
if /i "%~2"=="0x4" set "MODE=disabled"
if not defined MODE goto :eof
echo  %~1: startup type back to %MODE%
sc config %~1 start= %MODE% >> "%LOG%" 2>&1
goto :eof

:setdelayed
rem  "Automatic (Delayed Start)" is Automatic plus a delay flag.
call :known %~1
if "%OK%"=="0" goto :eof
findstr /i /c:"%~1 start 0x2" "%BEFORE%" >nul
if errorlevel 1 goto :eof
sc config %~1 start= delayed-auto >> "%LOG%" 2>&1
goto :eof

:stopagain
findstr /i /c:"%~1 running yes" "%BEFORE%" >nul
if not errorlevel 1 goto :eof
sc query %~1 | find "RUNNING" >nul
if errorlevel 1 goto :eof
echo  %~1: stopping it, it was not running before the fix
net stop %~1 /y >> "%LOG%" 2>&1
goto :eof

:check
call :known %~1
if "%OK%"=="0" goto :eof
set "CUR="
for /f "tokens=3" %%v in ('reg query "%SVCKEY%\%~1" /v Start 2^>nul ^| find "REG_DWORD"') do set "CUR=%%v"
if /i not "%CUR%"=="%~2" set "RESULT=FAIL"
if /i not "%CUR%"=="%~2" echo  %~1: startup type is %CUR%, expected %~2
goto :eof
