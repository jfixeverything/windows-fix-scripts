@echo off
setlocal
title Sticky Keys off
rem ------------------------------------------------------------------
rem  Stops the "Do you want to turn on Sticky Keys?" window that
rem  appears when you press Shift five times.
rem  It switches off three keyboard shortcuts, for your account only:
rem    Sticky Keys   (Shift five times)
rem    Filter Keys   (hold right Shift for eight seconds)
rem    Toggle Keys   (hold Num Lock for five seconds)
rem  The features themselves are not removed: you can still turn them
rem  on in Settings, Ease of Access, Keyboard.
rem  It works at once, no sign-out needed.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  Switching off the Sticky Keys, Filter Keys and Toggle Keys shortcuts...
echo.
rem --- For undo.bat: remember the three settings from before (first run only) ---
if not exist "%~dp0sticky-keys-before.txt" for %%k in ("StickyKeys" "Keyboard Response" "ToggleKeys") do for /f "tokens=3" %%v in ('reg query "HKCU\Control Panel\Accessibility\%%~k" /v Flags 2^>nul ^| find "REG_SZ"') do >>"%~dp0sticky-keys-before.txt" echo %%~k=%%v
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: pressing Shift five times no longer opens anything.
if not "%RC%"=="0" echo  FAIL: a shortcut could not be switched off.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$u = Add-Type -Name U -Namespace JFix -PassThru -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a, uint b, int[] c, uint d);'
$left = 0
function Off($name, $get, $set, $len, $key) {
  $path = "HKCU:\Control Panel\Accessibility\$key"
  # 1. the saved setting: clear the "shortcut is active" bit (value 4)
  $flags = [int](Get-ItemProperty $path).Flags -band (-bnot 4)
  Set-ItemProperty $path Flags ([string]$flags)
  # 2. the running session, so it works without signing out
  $s = New-Object int[] $len; $s[0] = $len * 4
  if ($u::SystemParametersInfo($get, $s[0], $s, 0)) { $s[1] = $s[1] -band (-bnot 4); [void]$u::SystemParametersInfo($set, $s[0], $s, 3) }
  if ([int](Get-ItemProperty $path).Flags -band 4) { $script:left++; "  $name shortcut: still on" } else { "  $name shortcut: off" }
}
Off 'Sticky Keys' 0x3A 0x3B 2 'StickyKeys'
Off 'Filter Keys' 0x32 0x33 6 'Keyboard Response'
Off 'Toggle Keys' 0x34 0x35 2 'ToggleKeys'
exit $left
