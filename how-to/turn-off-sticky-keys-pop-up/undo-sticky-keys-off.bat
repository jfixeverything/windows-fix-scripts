@echo off
setlocal
title Undo: Sticky Keys off
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Puts the three keyboard shortcuts back to how they were before the
rem  first run of the Sticky Keys file, for your account only:
rem    Sticky Keys   (Shift five times)
rem    Filter Keys   (hold right Shift for eight seconds)
rem    Toggle Keys   (hold Num Lock for five seconds)
rem  It reads the old settings from sticky-keys-before.txt, which that
rem  file saved next to itself. If that note is not there, it changes
rem  nothing. It works at once. No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "WF_BEFORE=%~dp0sticky-keys-before.txt"

echo.
echo  Undo: Sticky Keys, Filter Keys and Toggle Keys shortcuts
echo.
if exist "%WF_BEFORE%" goto havefile
echo  NOTHING TO UNDO: sticky-keys-before.txt is not next to this file.
echo  The Sticky Keys file was not run from this folder, or it was already
echo  undone. Nothing was changed.
echo  You can switch the shortcuts on by hand in Settings, Ease of Access
echo  (or Accessibility), Keyboard.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
echo  This script will put the three shortcut settings back to what they
echo  were before. If they were on, pressing Shift five times asks about
echo  Sticky Keys again.
echo.
if "%AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the keyboard shortcuts are as they were before.
if not "%RC%"=="0" echo  FAIL: a shortcut could not be put back. Set it by hand in Settings, Keyboard.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RC%"=="0" move /y "%WF_BEFORE%" "%WF_BEFORE%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RC%"=="0" exit /b 0
exit /b 1

#POWERSHELL-PART#
$u = Add-Type -Name U -Namespace JFixUndo -PassThru -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a, uint b, int[] c, uint d);'
# per setting: number to read it, number to write it, size
$spi = @{ 'StickyKeys' = @(0x3A, 0x3B, 2); 'Keyboard Response' = @(0x32, 0x33, 6); 'ToggleKeys' = @(0x34, 0x35, 2) }
$bad = 0; $done = 0
foreach ($line in Get-Content -LiteralPath $env:WF_BEFORE) {
  $i = $line.IndexOf('=')
  if ($i -lt 1) { continue }
  $key = $line.Substring(0, $i).Trim(); $old = $line.Substring($i + 1).Trim()
  if (-not $spi.ContainsKey($key) -or $old -notmatch '^\d+$') { continue }
  $path = "HKCU:\Control Panel\Accessibility\$key"
  $get = $spi[$key][0]; $set = $spi[$key][1]; $len = $spi[$key][2]
  # 1. the running session: put the "shortcut is active" bit (value 4) back
  $s = New-Object int[] $len; $s[0] = $len * 4
  if ($u::SystemParametersInfo($get, $s[0], $s, 0)) {
    if ([int]$old -band 4) { $s[1] = $s[1] -bor 4 } else { $s[1] = $s[1] -band (-bnot 4) }
    [void]$u::SystemParametersInfo($set, $s[0], $s, 3)
  }
  # 2. the saved setting: exactly the old value
  Set-ItemProperty $path Flags ([string]$old)
  $done++
  if ([string](Get-ItemProperty $path).Flags -eq $old) { "  ${key}: back to $old" } else { $bad++; "  ${key}: could not be put back" }
}
if ($done -eq 0) { '  The saved settings could not be read.'; exit 1 }
exit $bad
