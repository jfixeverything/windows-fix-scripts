@echo off
setlocal
title Add to PATH
rem ------------------------------------------------------------------
rem  Adds a folder to your PATH, so that the programs in that folder
rem  can be started by name from any Command Prompt or the Run box.
rem  It changes the PATH of your own user account only, keeps
rem  everything that is already in it, and never adds a folder twice.
rem  (The old "setx" trick can cut a long PATH short. This does not.)
rem  No administrator rights needed.
rem  Usage: double-click, then drag the folder into the window.
rem  /auto = no questions: adds the Tools folder in your user folder.
rem ------------------------------------------------------------------
set "AP_AUTO=0"
if /i "%~1"=="/auto" set "AP_AUTO=1"

echo.
echo  Add a folder to your PATH
echo.
rem --- For undo.bat: the folder that gets added is noted in this file ---
set "AP_BEFORE=%~dp0path-before.txt"
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the folder is in your PATH. Open a NEW Command Prompt to use it.
if "%RC%"=="1" echo  FAIL: the PATH could not be changed.
if "%RC%"=="2" echo  Nothing was changed.
echo  Restart needed: no
echo.
if "%AP_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
if ($env:AP_AUTO -eq '1') { $dir = "$env:USERPROFILE\Tools" }
else { $dir = (Read-Host '  Drag the folder into this window and press Enter').Trim('"', ' ') }
if (-not $dir) { exit 2 }
if (-not (Test-Path -LiteralPath $dir -PathType Container)) { ''; '  STOP: that folder does not exist.'; exit 2 }
$dir = (Get-Item -LiteralPath $dir).FullName.TrimEnd('\')
# Read your PATH exactly as it is stored, without filling in things like %USERPROFILE%
$key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment')
$raw = [string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
$parts = @($raw -split ';' | Where-Object { $_ })
''
"  Folders in your PATH now: $($parts.Count)"
if (($parts | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') }) -contains $dir) {
  "  Already in your PATH: $dir"; exit 0
}
# Add it at the end and tell Windows, so new windows see it right away
[Environment]::SetEnvironmentVariable('Path', (($parts + $dir) -join ';'), 'User')
$after = [string][Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment').GetValue('Path', '', 'DoNotExpandEnvironmentNames')
# For undo.bat: note the folder that was added, so undo can take exactly that one out again
if (($after -split ';') -contains $dir) { Add-Content -LiteralPath $env:AP_BEFORE -Value $dir -Encoding UTF8 -ErrorAction SilentlyContinue }
if (($after -split ';') -contains $dir) { "  Added: $dir"; exit 0 } else { exit 1 }
