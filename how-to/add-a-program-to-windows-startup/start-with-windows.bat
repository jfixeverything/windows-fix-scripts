@echo off
setlocal
title Start with Windows
rem ------------------------------------------------------------------
rem  Makes a program, a file or a folder open by itself every time you
rem  sign in to Windows. It does that the official way: it puts a
rem  shortcut into your personal Startup folder. Nothing else changes.
rem  To undo it, delete that shortcut from the Startup folder.
rem  No administrator rights needed.
rem  Usage: double-click, then drag the program or file into the window.
rem  /auto = no questions: adds Documents\todo.txt. Only for testing.
rem ------------------------------------------------------------------
set "SW_AUTO=0"
if /i "%~1"=="/auto" set "SW_AUTO=1"
rem --- for undo.bat: every shortcut this file adds is noted next to this file
set "SW_HERE=%~dp0"

echo.
echo  Start a program or file together with Windows
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: it will open at your next sign-in.
if "%RC%"=="1" echo  FAIL: the shortcut could not be made.
if "%RC%"=="2" echo  Nothing was changed.
echo  Restart needed: no
echo.
if "%SW_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$startup = [Environment]::GetFolderPath('Startup')
$now = @(Get-ChildItem $startup -Filter *.lnk -ErrorAction SilentlyContinue)
"  Your Startup folder: $startup"
if ($now) { '  In it now:'; $now | ForEach-Object { "    $($_.BaseName)" } } else { '  In it now: nothing' }
''
if ($env:SW_AUTO -eq '1') { $target = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'todo.txt' }
else { $target = (Read-Host '  Drag a program or file into this window and press Enter').Trim('"', ' ') }
if (-not $target) { exit 2 }
if (-not (Test-Path -LiteralPath $target)) { ''; '  STOP: that file does not exist.'; exit 2 }
$item = Get-Item -LiteralPath $target
$name = if ($item.PSIsContainer) { $item.Name } else { $item.BaseName }
$lnk = Join-Path $startup "$name.lnk"
# for undo.bat: note the shortcut, unless one with this name was there already
if ($env:SW_HERE -and -not (Test-Path -LiteralPath $lnk)) { Add-Content -LiteralPath (Join-Path $env:SW_HERE 'startup-shortcuts-created.txt') -Value $lnk -ErrorAction SilentlyContinue }
$sc = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$sc.TargetPath = $item.FullName
if (-not $item.PSIsContainer) { $sc.WorkingDirectory = $item.DirectoryName }
$sc.Save()
''
if (Test-Path -LiteralPath $lnk) { "  Added: $name  ->  $($item.FullName)"; exit 0 } else { exit 1 }
