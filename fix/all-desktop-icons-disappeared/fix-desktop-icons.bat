@echo off
setlocal
title Fix: desktop icons are missing
rem ------------------------------------------------------------------
rem  Brings back desktop icons that all disappeared at once, by
rem  switching "Show desktop icons" back on for your user account.
rem  It sends the desktop the same command as the right-click menu
rem  (View, Show desktop icons). No administrator rights needed.
rem  No files are touched and nothing is restarted.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0fix-desktop-icons-log.txt"
set "KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"

echo.
echo  Fix: all desktop icons are missing
echo.
echo  "Show desktop icons" setting right now (0x1 = icons are hidden):
reg query "%KEY%" /v HideIcons 2>nul | find "HideIcons"
if errorlevel 1 echo    (not set)
echo.
echo  This script will:
echo    1. Check whether "Show desktop icons" is switched off
echo    2. If it is, switch it back on, the same way the right-click menu does
echo.
if "%AUTO%"=="0" pause
echo [%date% %time%] started > "%LOG%"
reg query "%KEY%" /v HideIcons >> "%LOG%" 2>&1

reg query "%KEY%" /v HideIcons 2>nul | find "0x1" >nul
if errorlevel 1 goto notoff

rem --- for undo.bat: remember that the icons were switched off before this fix
if not exist "%~dp0desktop-icons-before.txt" reg query "%KEY%" /v HideIcons > "%~dp0desktop-icons-before.txt" 2>nul
rem --- The PowerShell lines at the bottom of this file do the switching ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" >> "%LOG%" 2>&1
timeout /t 3 /nobreak >nul

set "RESULT=FAIL"
reg query "%KEY%" /v HideIcons 2>nul | find "0x0" >nul
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: "Show desktop icons" is on. Look at your desktop.
if "%RESULT%"=="FAIL" echo  FAIL: the setting could not be changed. See fix-desktop-icons-log.txt next to this file.
goto done

:notoff
set "RESULT=PASS"
echo  "Show desktop icons" is already on, so this is not your problem.
echo  If the icons are still missing, open your Desktop folder in File Explorer:
echo  if the files are there, restart the PC. If they are not, check the Recycle Bin.

:done
echo  Restart needed: no
echo result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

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
