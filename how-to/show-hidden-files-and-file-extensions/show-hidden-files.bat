@echo off
setlocal
title Show hidden files
rem ------------------------------------------------------------------
rem  Shows file name extensions (.jpg, .txt, .exe) and hidden files in
rem  every folder, or hides them again.
rem  It changes two values in your own user settings. No administrator
rem  rights needed, nothing is installed, no file is touched.
rem  Usage: double-click.   /auto = no questions, show both.
rem ------------------------------------------------------------------
set "AUTO=0"
set "PICK=1"
if /i "%~1"=="/auto" set "AUTO=1"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  File extensions and hidden files
echo.
echo    1 = Show file extensions and hidden files
echo    2 = Hide them again (how Windows ships)
echo.
if "%AUTO%"=="0" choice /c 12 /n /m "  Press 1 or 2: "
if "%AUTO%"=="0" set "PICK=%errorlevel%"

rem --- HideFileExt: 0 = show extensions.  Hidden: 1 = show hidden files, 2 = do not ---
set "EXT=0"
set "HID=1"
if "%PICK%"=="2" set "EXT=1"
if "%PICK%"=="2" set "HID=2"
rem --- for undo.bat: remember both values as they were before the first run
if not exist "%~dp0show-files-before.txt" (reg query "%KEY%" /v HideFileExt & reg query "%KEY%" /v Hidden) > "%~dp0show-files-before.txt" 2>nul
reg add "%KEY%" /v HideFileExt /t REG_DWORD /d %EXT% /f >nul
reg add "%KEY%" /v Hidden /t REG_DWORD /d %HID% /f >nul

rem --- Tell the open folder windows to redraw (PowerShell lines at the bottom) ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" >nul 2>&1

rem --- Check the result ---
set "RESULT=FAIL"
reg query "%KEY%" /v HideFileExt | find "0x%EXT%" >nul && reg query "%KEY%" /v Hidden | find "0x%HID%" >nul && set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" if "%PICK%"=="1" echo  PASS: file extensions and hidden files are now shown.
if "%RESULT%"=="PASS" if "%PICK%"=="2" echo  PASS: file extensions and hidden files are hidden again.
if "%RESULT%"=="FAIL" echo  FAIL: the settings could not be changed. A policy on this PC may lock them.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

#POWERSHELL-PART#
$sig = '[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr SendMessageTimeout(IntPtr h, uint m, UIntPtr w, string l, uint f, uint t, out UIntPtr r);'
$u = Add-Type -MemberDefinition $sig -Name Msg -Namespace ShowFiles -PassThru
$r = [UIntPtr]::Zero
[void]$u::SendMessageTimeout([IntPtr]0xffff, 0x1A, [UIntPtr]::Zero, 'ShellState', 2, 2000, [ref]$r)
foreach ($w in (New-Object -ComObject Shell.Application).Windows()) { try { $w.Refresh() } catch {} }
