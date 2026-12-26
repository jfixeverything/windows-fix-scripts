@echo off
setlocal
title Undo: Command window here
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the right-click menu back to how it was before the first run
rem  of the command window file: if "Open command window here" was not
rem  there before, it is removed again; if it was already there, it is
rem  put back (in the form that file writes it).
rem  It reads this from cmd-here-before.txt, which that file saved next
rem  to itself. If that note is not there, it changes nothing.
rem  Only your own user settings (HKCU\Software\Classes) are touched.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BASE=HKCU\Software\Classes"
set "BEFORE=%~dp0cmd-here-before.txt"

echo.
echo  Undo: "Open command window here" in the right-click menu
echo.
if exist "%BEFORE%" goto havefile
echo  NOTHING TO UNDO: cmd-here-before.txt is not next to this file.
echo  The command window file was not run from this folder, or it was
echo  already undone. Nothing was changed.
echo  To remove the entry anyway, run that file and press 2.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
echo  This script will put the right-click menu back as it was before:
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do echo    %%a   before: %%b
echo  "absent" = the entry is removed again.  "present" = it is put back.
echo.
if "%AUTO%"=="0" pause

for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do call :putback "%%a" %%b

rem --- Check the result ---
set "RESULT=PASS"
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do call :check "%%a" %%b
echo.
if "%RESULT%"=="PASS" echo  PASS: the right-click menu is as it was before.
if "%RESULT%"=="FAIL" echo  FAIL: the right-click menu could not be put back.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RESULT%"=="PASS" move /y "%BEFORE%" "%BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

rem ==================================================================
rem  Helpers. %1 = place in the menu, %2 = absent or present (before).
rem ==================================================================
:known
set "OK=0"
for %%K in ("Directory\Background\shell" "Directory\shell" "Drive\shell") do if /i "%~1"=="%%~K" set "OK=1"
goto :eof

:putback
call :known "%~1"
if "%OK%"=="0" goto :eof
if /i "%~2"=="absent" goto pb_remove
if /i "%~2"=="present" goto pb_add
goto :eof
:pb_remove
reg query "%BASE%\%~1\OpenCmdHere" >nul 2>&1
if errorlevel 1 goto :eof
reg delete "%BASE%\%~1\OpenCmdHere" /f >nul 2>&1
echo  Removed the entry from: %~1
goto :eof
:pb_add
reg query "%BASE%\%~1\OpenCmdHere\command" >nul 2>&1
if not errorlevel 1 goto :eof
reg add "%BASE%\%~1\OpenCmdHere" /ve /d "Open command window here" /f >nul
reg add "%BASE%\%~1\OpenCmdHere" /v Icon /d "cmd.exe" /f >nul
reg add "%BASE%\%~1\OpenCmdHere\command" /ve /d "cmd.exe /s /k pushd \"%%V\"" /f >nul
echo  Put the entry back in: %~1
goto :eof

:check
call :known "%~1"
if "%OK%"=="0" goto :eof
if /i "%~2"=="absent" goto ck_absent
if /i "%~2"=="present" goto ck_present
goto :eof
:ck_absent
reg query "%BASE%\%~1\OpenCmdHere" >nul 2>&1
if not errorlevel 1 set "RESULT=FAIL"
goto :eof
:ck_present
reg query "%BASE%\%~1\OpenCmdHere\command" >nul 2>&1
if errorlevel 1 set "RESULT=FAIL"
goto :eof
