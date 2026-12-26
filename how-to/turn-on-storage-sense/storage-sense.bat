@echo off
setlocal
title Storage Sense
rem ------------------------------------------------------------------
rem  Switches Storage Sense on, or off again, for your user account.
rem  Storage Sense is the cleaner that is built into Windows. With
rem  these settings it runs by itself once a month and removes:
rem    - temporary files that programs no longer use
rem    - files that have been in the Recycle Bin for more than 30 days
rem  Your Downloads folder is NOT touched.
rem  These are the same switches as Settings - System - Storage.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = no questions, switches it on.
rem ------------------------------------------------------------------
set "K=HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy"
set "PICK=1"
echo.
echo  Storage Sense: let Windows clean up by itself
echo.
echo    1 = switch it ON  (monthly, temporary files + Recycle Bin over 30 days)
echo    2 = switch it OFF (Windows default)
echo.
if /i not "%~1"=="/auto" choice /c 12 /n /m "  Press 1 or 2: "
if /i not "%~1"=="/auto" set "PICK=%errorlevel%"

rem --- For undo.bat: remember the settings from before (first run only) ---
if not exist "%~dp0storage-sense-before.txt" for %%n in (01 2048 04 08 256 32 512) do (
  reg query "%K%" /v %%n >nul 2>&1 || >>"%~dp0storage-sense-before.txt" echo %%n notset
  for /f "tokens=3" %%v in ('reg query "%K%" /v %%n 2^>nul ^| find "REG_DWORD"') do >>"%~dp0storage-sense-before.txt" echo %%n %%v
)
if "%PICK%"=="2" goto off
reg add "%K%" /v 01   /t REG_DWORD /d 1  /f >nul
rem  2048 = how often, in days.  04 = temporary files.
reg add "%K%" /v 2048 /t REG_DWORD /d 30 /f >nul
reg add "%K%" /v 04   /t REG_DWORD /d 1  /f >nul
rem  08 + 256 = Recycle Bin, after 30 days.  32 + 512 = Downloads: never.
reg add "%K%" /v 08   /t REG_DWORD /d 1  /f >nul
reg add "%K%" /v 256  /t REG_DWORD /d 30 /f >nul
reg add "%K%" /v 32   /t REG_DWORD /d 0  /f >nul
reg add "%K%" /v 512  /t REG_DWORD /d 0  /f >nul
set "WANT=1"
goto check
:off
reg add "%K%" /v 01 /t REG_DWORD /d 0 /f >nul
set "WANT=0"

:check
set "NOW="
for /f "tokens=3" %%v in ('reg query "%K%" /v 01 2^>nul ^| find "REG_DWORD"') do set "NOW=%%v"
echo.
if "%NOW%"=="0x1" echo   Storage Sense is now: ON
if "%NOW%"=="0x0" echo   Storage Sense is now: OFF
echo.
set "RC=1"
if "%NOW%"=="0x%WANT%" set "RC=0"
if "%RC%"=="0" echo  PASS: the setting was changed.
if "%RC%"=="1" echo  FAIL: the setting could not be changed.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%
