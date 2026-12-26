@echo off
setlocal
title Undo: Add to PATH
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Takes the folder that "Add to PATH" added out of the PATH of
rem  your user account again. Everything else in your PATH stays.
rem  It reads which folder that was from path-before.txt, which that
rem  file saved next to itself. If it is not there, it changes nothing.
rem  The folder itself and the files in it are not touched.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "UNDO_BEFORE=%~dp0path-before.txt"

if exist "%UNDO_BEFORE%" goto havebefore
echo.
echo  NOTHING TO UNDO: path-before.txt was not found next to this file.
echo  "Add to PATH" did not add a folder from here, or it was already undone.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havebefore

echo.
echo  Undo for: Add a folder to your PATH
echo.
echo  This script will:
echo    1. Read path-before.txt next to this file: it names the folder
echo       that "Add to PATH" added
echo    2. Take that folder out of the PATH of your user account again
echo.
echo  Everything else in your PATH stays as it is. The folder itself
echo  and its files are not deleted.
echo.
if "%AUTO%"=="0" pause
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" goto pass
if "%RC%"=="3" goto nothing
echo  FAIL: the PATH could not be changed. See the lines above.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 1

:pass
rem --- Used up: the next run of "Add to PATH" starts a fresh list ---
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  PASS: the folder is out of your PATH again. Open a NEW Command Prompt to see it.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b 0

:nothing
del /q "%UNDO_BEFORE%" >nul 2>&1
echo  NOTHING TO UNDO: the folder is not in your PATH any more.
echo  Nothing was changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$removed = 0
try {
  $key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true)
  $dirs = @(Get-Content -LiteralPath $env:UNDO_BEFORE -Encoding UTF8 | ForEach-Object { $_.Trim().TrimEnd('\') } | Where-Object { $_ })
  foreach ($dir in $dirs) {
    # Read your PATH exactly as it is stored, and keep every folder except the one that was added
    $raw = [string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
    $parts = @($raw -split ';' | Where-Object { $_ })
    $keep = @($parts | Where-Object { $_.TrimEnd('\') -ne $dir })
    if ($keep.Count -eq $parts.Count) { "  Not in your PATH any more: $dir"; continue }
    if ($keep.Count) { $key.SetValue('Path', ($keep -join ';'), $key.GetValueKind('Path')) } else { $key.DeleteValue('Path', $false) }
    "  Taken out of your PATH: $dir"
    $removed++
  }
  # Check, then tell Windows that the PATH changed, so new windows see it right away
  $after = @(([string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')) -split ';' | ForEach-Object { $_.TrimEnd('\') })
  foreach ($dir in $dirs) { if ($after -contains $dir) { exit 1 } }
  if ($removed) { [Environment]::SetEnvironmentVariable('WINFIX_UNDO_NOTIFY', $null, 'User') }
} catch { "  $($_.Exception.Message)"; exit 1 }
if (-not $removed) { exit 3 }
exit 0
