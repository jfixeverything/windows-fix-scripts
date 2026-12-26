@echo off
setlocal
title Undo: Explorer start page
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the File Explorer start page back to what it was before
rem  fix.bat changed it (This PC or Quick access). It reads the old
rem  setting from explorer-start-before.txt, which fix.bat saved next to
rem  itself. It changes one value in your own user settings. No
rem  administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
set "BEFORE=%~dp0explorer-start-before.txt"

echo.
echo  Undo: what File Explorer opens with
echo.
rem --- Without the saved file there is nothing to put back ---
if not exist "%BEFORE%" goto nothing

rem --- Read the old value that fix.bat saved.
rem --- The line looks like:  LaunchTo  REG_DWORD  0x2   or:  LaunchTo NOTSET
set "OLDTYPE="
set "OLD="
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do if /i "%%a"=="LaunchTo" set "OLDTYPE=%%b"
for /f "usebackq tokens=1,3" %%a in ("%BEFORE%") do if /i "%%a"=="LaunchTo" set "OLD=%%b"
set "OLDTEXT="
if /i "%OLDTYPE%"=="NOTSET" set "OLDTEXT=not set, Windows chooses"
if /i "%OLDTYPE%"=="REG_DWORD" if defined OLD set "OLDTEXT=number %OLD%"
if /i "%OLDTYPE%"=="REG_DWORD" if /i "%OLD%"=="0x1" set "OLDTEXT=This PC"
if /i "%OLDTYPE%"=="REG_DWORD" if /i "%OLD%"=="0x2" set "OLDTEXT=Quick access"
if /i "%OLDTYPE%"=="REG_DWORD" if /i "%OLD%"=="0x3" set "OLDTEXT=Downloads"
if not defined OLDTEXT goto unreadable

echo  Before the fix, File Explorer opened with: %OLDTEXT%
echo.
echo  This script will put that setting back. Nothing else is changed.
echo.
if "%AUTO%"=="0" pause

set "RESULT=FAIL"
if /i "%OLDTYPE%"=="NOTSET" goto removevalue

rem --- LaunchTo: 1 = This PC, 2 = Quick access ---
reg add "%KEY%" /v LaunchTo /t REG_DWORD /d %OLD% /f >nul
reg query "%KEY%" /v LaunchTo | find /i "%OLD%" >nul
if not errorlevel 1 set "RESULT=PASS"
goto report

:removevalue
rem --- The value did not exist before the fix, so take it away again ---
reg delete "%KEY%" /v LaunchTo /f >nul 2>&1
reg query "%KEY%" /v LaunchTo >nul 2>&1
if errorlevel 1 set "RESULT=PASS"

:report
rem --- The saved file is used up now. A later run of fix.bat saves a new one. ---
if "%RESULT%"=="PASS" del "%BEFORE%" >nul 2>&1
echo.
if "%RESULT%"=="PASS" echo  PASS: File Explorer opens the way it did before the fix: %OLDTEXT%.
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be put back.
echo  It counts for the next File Explorer window you open. Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: explorer-start-before.txt is not next to this file. The
echo  fix was not run from this folder, or it was already undone.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

:unreadable
echo  FAIL: explorer-start-before.txt could not be read. Nothing was changed.
echo  You can choose by hand: run fix.bat again and press 1 or 2.
echo.
if "%AUTO%"=="0" pause
exit /b 1
