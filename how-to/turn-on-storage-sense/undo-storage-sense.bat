@echo off
setlocal
title Undo: Storage Sense
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the Storage Sense settings of your user account back to what
rem  they were before the first run of the Storage Sense file (on or
rem  off, how often, temporary files, Recycle Bin, Downloads).
rem  It reads the old values from storage-sense-before.txt, which that
rem  file saved next to itself. If that note is not there, it changes
rem  nothing. Files that Storage Sense already cleaned up in the
rem  meantime cannot be brought back.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "K=HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy"
set "BEFORE=%~dp0storage-sense-before.txt"

echo.
echo  Undo: Storage Sense
echo.
if exist "%BEFORE%" goto havefile
echo  NOTHING TO UNDO: storage-sense-before.txt is not next to this file.
echo  The Storage Sense file was not run from this folder, or it was
echo  already undone. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
echo  This script will put the Storage Sense settings back to what they
echo  were before (01 = on or off; "notset" = the value is removed):
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do echo    %%a   %%b
echo  Files that Storage Sense already cleaned up cannot be brought back.
echo.
if "%AUTO%"=="0" pause

for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do call :putback %%a %%b

rem --- Read the values back to check them ---
set "RESULT=PASS"
for /f "usebackq tokens=1,2" %%a in ("%BEFORE%") do call :check %%a %%b
echo.
if "%RESULT%"=="PASS" echo  PASS: the Storage Sense settings are as they were before.
if "%RESULT%"=="FAIL" echo  FAIL: a setting could not be put back. Set it by hand in Settings, System, Storage.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RESULT%"=="PASS" move /y "%BEFORE%" "%BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

rem ==================================================================
rem  Helpers. %1 = name of the value, %2 = old value, or notset.
rem ==================================================================
:known
set "OK=0"
for %%n in (01 2048 04 08 256 32 512) do if "%~1"=="%%n" set "OK=1"
if /i "%~2"=="notset" goto :eof
echo %~2| findstr /r /i "^0x[0-9a-f][0-9a-f]*$" >nul || set "OK=0"
goto :eof

:putback
call :known %~1 %~2
if "%OK%"=="0" goto :eof
if /i "%~2"=="notset" reg delete "%K%" /v %~1 /f >nul 2>&1
if /i not "%~2"=="notset" reg add "%K%" /v %~1 /t REG_DWORD /d %~2 /f >nul
goto :eof

:check
call :known %~1 %~2
if "%OK%"=="0" goto :eof
set "NOW=notset"
for /f "tokens=3" %%v in ('reg query "%K%" /v %~1 2^>nul ^| find "REG_DWORD"') do set "NOW=%%v"
if /i not "%NOW%"=="%~2" set "RESULT=FAIL"
goto :eof
