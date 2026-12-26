@echo off
setlocal
title Command window here
rem ------------------------------------------------------------------
rem  Adds "Open command window here" to the right-click menu of
rem  folders, of the empty space inside a folder, and of drives.
rem  One click then opens Command Prompt already in that folder.
rem  Or removes the entry again.
rem  It only writes to your own user settings (HKCU\Software\Classes).
rem  No administrator rights needed; other users are not affected.
rem  Usage: double-click.   /auto = no questions, adds the entry.
rem ------------------------------------------------------------------
set "AUTO=0"
set "PICK=1"
if /i "%~1"=="/auto" set "AUTO=1"
set "BASE=HKCU\Software\Classes"

echo.
echo  "Open command window here" in the right-click menu
echo.
echo    1 = Add it
echo    2 = Remove it
echo.
if "%AUTO%"=="0" choice /c 12 /n /m "  Press 1 or 2: "
if "%AUTO%"=="0" set "PICK=%errorlevel%"
rem --- For undo.bat: note whether the entry was already there before (first run only) ---
if not exist "%~dp0cmd-here-before.txt" for %%K in ("Directory\Background\shell" "Directory\shell" "Drive\shell") do (
  reg query "%BASE%\%%~K\OpenCmdHere" >nul 2>&1
  if errorlevel 1 (>>"%~dp0cmd-here-before.txt" echo %%~K absent) else (>>"%~dp0cmd-here-before.txt" echo %%~K present)
)
set "RESULT=FAIL"
if "%PICK%"=="2" goto remove

rem --- Three places: empty space in a folder, a folder, a drive ---
for %%K in ("Directory\Background\shell" "Directory\shell" "Drive\shell") do (
  reg add "%BASE%\%%~K\OpenCmdHere" /ve /d "Open command window here" /f >nul
  reg add "%BASE%\%%~K\OpenCmdHere" /v Icon /d "cmd.exe" /f >nul
  reg add "%BASE%\%%~K\OpenCmdHere\command" /ve /d "cmd.exe /s /k pushd \"%%V\"" /f >nul
)
reg query "%BASE%\Directory\Background\shell\OpenCmdHere\command" >nul 2>&1 && set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the entry is added. Right-click a folder to see it.
goto done

:remove
for %%K in ("Directory\Background\shell" "Directory\shell" "Drive\shell") do reg delete "%BASE%\%%~K\OpenCmdHere" /f >nul 2>&1
reg query "%BASE%\Directory\Background\shell\OpenCmdHere" >nul 2>&1 || set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the entry is removed.

:done
if "%RESULT%"=="FAIL" echo  FAIL: the right-click menu could not be changed.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
