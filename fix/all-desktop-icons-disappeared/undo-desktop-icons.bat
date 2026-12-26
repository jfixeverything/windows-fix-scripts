@echo off
setlocal
title Undo: desktop icons are missing
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Switches "Show desktop icons" off again, if fix.bat switched it on.
rem  It knows that from desktop-icons-before.txt, which fix.bat saved
rem  next to this file. It sends the desktop the same command as the
rem  right-click menu (View, Show desktop icons). No files are touched.
rem  If that file is not there, nothing is changed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "BF=%~dp0desktop-icons-before.txt"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  Undo: switch "Show desktop icons" off again, as it was before the fix
echo.
if not exist "%BF%" goto nofile
find "0x1" "%BF%" >nul 2>&1
if errorlevel 1 goto nofile
reg query "%KEY%" /v HideIcons 2>nul | find "0x1" >nul
if not errorlevel 1 goto already

echo  This script will:
echo    1. Switch "Show desktop icons" off, the same way the right-click menu does
echo.
echo  Your desktop icons will be hidden again, like before the fix.
echo  The files themselves stay in your Desktop folder.
echo.
if "%AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file do the switching ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" >nul 2>&1
timeout /t 3 /nobreak >nul

set "RESULT=FAIL"
reg query "%KEY%" /v HideIcons 2>nul | find "0x1" >nul
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: "Show desktop icons" is off again, as it was before the fix.
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be changed. Right-click the desktop, View, Show desktop icons.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

:nofile
echo  NOTHING TO UNDO: desktop-icons-before.txt is not next to this file,
echo  so the fix did not switch anything from this folder. Nothing was changed.
goto nothingend
:already
echo  NOTHING TO UNDO: "Show desktop icons" is already off. Nothing was changed.
:nothingend
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
# Finds the window that draws the desktop icons and sends it the
# "Show desktop icons" menu command (number 0x7402).
$api = Add-Type -Name Desk -Namespace Fix -PassThru -MemberDefinition '
  [DllImport("user32.dll")] public static extern IntPtr FindWindow(string cls, string title);
  [DllImport("user32.dll")] public static extern IntPtr FindWindowEx(IntPtr parent, IntPtr after, string cls, string title);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr win, uint msg, IntPtr w, IntPtr l);'
$none = [IntPtr]::Zero
$any  = [NullString]::Value
$view = $api::FindWindowEx($api::FindWindow('Progman', $any), $none, 'SHELLDLL_DefView', $any)
$w = $none
while ($view -eq $none) {
  # with a slideshow wallpaper the icons live in a "WorkerW" window instead
  $w = $api::FindWindowEx($none, $w, 'WorkerW', $any)
  if ($w -eq $none) { break }
  $view = $api::FindWindowEx($w, $none, 'SHELLDLL_DefView', $any)
}
if ($view -eq $none) { 'desktop window not found'; exit 2 }
[void]$api::SendMessage($view, 0x111, [IntPtr]0x7402, $none)
'command sent to the desktop'
