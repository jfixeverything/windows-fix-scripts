@echo off
setlocal
title Undo: Show hidden files
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the two settings "file name extensions" and "hidden files"
rem  back to what they were before fix.bat changed them the first time.
rem  It reads the old values from show-files-before.txt, which fix.bat
rem  saved next to this file. No administrator rights needed, no file
rem  is touched. If that file is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BF=%~dp0show-files-before.txt"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  Undo: put "file extensions" and "hidden files" back as they were before
echo.
if not exist "%BF%" goto nothing

rem --- Read the old values. A value that is missing was not set before. ---
set "OLDEXT="
set "OLDHID="
for /f "tokens=1,3" %%a in ('findstr /i "REG_DWORD" "%BF%"') do if /i "%%a"=="HideFileExt" set "OLDEXT=%%b"
for /f "tokens=1,3" %%a in ('findstr /i "REG_DWORD" "%BF%"') do if /i "%%a"=="Hidden" set "OLDHID=%%b"

echo  Saved before the fix:
if defined OLDEXT echo    HideFileExt = %OLDEXT%   (0x1 = extensions are hidden)
if not defined OLDEXT echo    HideFileExt was not set
if defined OLDHID echo    Hidden      = %OLDHID%   (0x1 = hidden files are shown, 0x2 = not shown)
if not defined OLDHID echo    Hidden was not set
echo.
echo  This script will put these two values back and refresh the open folder windows.
echo.
if "%AUTO%"=="0" pause

if defined OLDEXT reg add "%KEY%" /v HideFileExt /t REG_DWORD /d %OLDEXT% /f >nul 2>&1
if not defined OLDEXT reg delete "%KEY%" /v HideFileExt /f >nul 2>&1
if defined OLDHID reg add "%KEY%" /v Hidden /t REG_DWORD /d %OLDHID% /f >nul 2>&1
if not defined OLDHID reg delete "%KEY%" /v Hidden /f >nul 2>&1

rem --- Tell the open folder windows to redraw (PowerShell lines at the bottom) ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" >nul 2>&1

rem --- Check the result ---
set "RESULT=PASS"
set "NOWEXT="
set "NOWHID="
for /f "tokens=3" %%v in ('reg query "%KEY%" /v HideFileExt 2^>nul ^| find "REG_DWORD"') do set "NOWEXT=%%v"
for /f "tokens=3" %%v in ('reg query "%KEY%" /v Hidden 2^>nul ^| find "REG_DWORD"') do set "NOWHID=%%v"
if /i not "%NOWEXT%"=="%OLDEXT%" set "RESULT=FAIL"
if /i not "%NOWHID%"=="%OLDHID%" set "RESULT=FAIL"
echo.
if "%RESULT%"=="PASS" echo  PASS: both settings are back as they were before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the settings could not be put back. A policy on this PC may lock them.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nothing
echo  NOTHING TO UNDO: show-files-before.txt is not next to this file,
echo  so the fix was not run from this folder. Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$sig = '[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr SendMessageTimeout(IntPtr h, uint m, UIntPtr w, string l, uint f, uint t, out UIntPtr r);'
$u = Add-Type -MemberDefinition $sig -Name Msg -Namespace ShowFiles -PassThru
$r = [UIntPtr]::Zero
[void]$u::SendMessageTimeout([IntPtr]0xffff, 0x1A, [UIntPtr]::Zero, 'ShellState', 2, 2000, [ref]$r)
foreach ($w in (New-Object -ComObject Shell.Application).Windows()) { try { $w.Refresh() } catch {} }
