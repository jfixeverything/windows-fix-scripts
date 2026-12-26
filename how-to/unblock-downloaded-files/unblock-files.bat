@echo off
setlocal
title Unblock files
rem ------------------------------------------------------------------
rem  Removes the "this file came from the internet" mark from all
rem  files in one folder and its subfolders. That mark is why Windows
rem  shows a security warning, why scripts refuse to run, and why some
rem  help files open with empty pages.
rem  It lists the marked files first and asks before it changes them.
rem  The files themselves are not changed, only the mark is removed.
rem  ONLY use it on files you trust: the mark is a safety net.
rem  No administrator rights needed.
rem  Usage: double-click.
rem  /auto = no questions: unblocks Downloads\Tools.
rem          Only meant for testing this file.
rem ------------------------------------------------------------------
set "UB_AUTO=0"
if /i "%~1"=="/auto" set "UB_AUTO=1"

echo.
echo  Unblock downloaded files
echo.
rem --- For undo.bat: the list of unblocked files and their old marks is saved in this file ---
set "UB_BEFORE=%~dp0unblock-before.txt"
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: no file in that folder is blocked any more.
if "%RC%"=="1" echo  FAIL: some files are still blocked. See the lines above.
echo  Restart needed: no
echo.
if "%UB_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$auto = $env:UB_AUTO -eq '1'
if ($auto) { $dir = "$env:USERPROFILE\Downloads\Tools" }
else {
  $dir = (Read-Host '  Folder (drag it into this window, or type its path)').Trim('"', ' ')
  if (-not $dir -or -not (Test-Path -LiteralPath $dir -PathType Container)) { ''; '  STOP: that folder does not exist. Nothing was changed.'; exit 2 }
}
function Get-Blocked { @(Get-ChildItem -LiteralPath $dir -File -Recurse -ErrorAction SilentlyContinue | Where-Object { Get-Item -LiteralPath $_.FullName -Stream Zone.Identifier -ErrorAction SilentlyContinue }) }
$blocked = Get-Blocked
''
if (-not $blocked) { '  No file in that folder is blocked. Nothing to do.'; exit 0 }
"  Blocked files: $($blocked.Count)"
foreach ($f in $blocked | Select-Object -First 15) { "     $($f.FullName.Substring($dir.Length).TrimStart('\'))" }
if ($blocked.Count -gt 15) { "     ... and $($blocked.Count - 15) more" }
''
if (-not $auto) {
  $a = Read-Host '  Do you trust these files? Type Y and press Enter to unblock them'
  if ($a -ne 'y') { '  Nothing was changed.'; exit 2 }
}
# For undo.bat: note each file and its mark before the mark is removed (one line per file, tabs between the parts)
$blocked | ForEach-Object { $_.FullName + "`t" + (@(Get-Content -LiteralPath $_.FullName -Stream Zone.Identifier -ErrorAction SilentlyContinue) -join "`t") } | Add-Content -LiteralPath $env:UB_BEFORE -Encoding UTF8 -ErrorAction SilentlyContinue
$blocked | Unblock-File -ErrorAction SilentlyContinue
$left = Get-Blocked
"  Unblocked: $($blocked.Count - $left.Count) of $($blocked.Count)"
if ($left) { exit 1 } else { exit 0 }
