@echo off
setlocal
title Undo: Start with Windows
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  Removes from your Startup folder the shortcuts that fix.bat put
rem  there, so those programs no longer open when you sign in.
rem  It reads the list from startup-shortcuts-created.txt next to this
rem  file. The programs and files themselves are not touched, and
rem  other shortcuts in the Startup folder stay. A shortcut with the
rem  same name that was there before the fix is not on the list.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "SW_AUTO=0"
if /i "%~1"=="/auto" set "SW_AUTO=1"
set "SW_HERE=%~dp0"

echo.
echo  Undo: stop starting it together with Windows
echo.
if not exist "%~dp0startup-shortcuts-created.txt" goto nothing
echo  This script will remove from your Startup folder the shortcuts that
echo  the fix put there. They are listed in startup-shortcuts-created.txt.
echo  The programs and files they point to are not touched.
echo.
if "%SW_AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the shortcuts are removed. Nothing extra opens at your next sign-in.
if "%RC%"=="1" echo  FAIL: a shortcut could not be removed. Press Win+R, type shell:startup and delete it by hand.
if "%RC%"=="2" echo  NOTHING TO UNDO: none of those shortcuts is in the Startup folder any more. Nothing was changed.
echo  Restart needed: no
echo.
if "%SW_AUTO%"=="0" pause
if "%RC%"=="1" exit /b 1
exit /b 0

:nothing
echo  NOTHING TO UNDO: startup-shortcuts-created.txt is not next to this file,
echo  so the fix did not add a shortcut from this folder. Nothing was changed.
echo.
if "%SW_AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$list = Join-Path $env:SW_HERE 'startup-shortcuts-created.txt'
$startup = [Environment]::GetFolderPath('Startup')
$all = @(Get-Content -LiteralPath $list | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -Unique)
# only shortcuts that are on the list, are in the Startup folder and still exist
$mine = @($all | Where-Object { $_ -like '*.lnk' -and [IO.Path]::GetDirectoryName($_) -eq $startup -and (Test-Path -LiteralPath $_ -PathType Leaf) })
if (-not $mine) { Remove-Item -LiteralPath $list -Force -ErrorAction SilentlyContinue; exit 2 }
$bad = 0
foreach ($l in $mine) {
  Remove-Item -LiteralPath $l -Force -ErrorAction SilentlyContinue
  if (Test-Path -LiteralPath $l) { $bad++; "  Could not remove: $([IO.Path]::GetFileNameWithoutExtension($l))" } else { "  Removed: $([IO.Path]::GetFileNameWithoutExtension($l))" }
}
if ($bad) { exit 1 }
Remove-Item -LiteralPath $list -Force -ErrorAction SilentlyContinue
exit 0
