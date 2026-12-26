@echo off
setlocal
title Undo: Rename many files
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Gives the files that fix.bat renamed last their old names back.
rem  It reads the folder from rename-last-folder.txt next to this file
rem  and the old names from rename-log.txt in that folder.
rem  It shows a preview and asks first. Files you renamed, moved or
rem  deleted yourself afterwards are left alone.
rem  If one of the two files is missing, nothing is changed.
rem  Usage: double-click.   /auto = no questions.
rem ------------------------------------------------------------------
set "RN_AUTO=0"
if /i "%~1"=="/auto" set "RN_AUTO=1"
set "RN_HERE=%~dp0"

echo.
echo  Undo: give the renamed files their old names back
echo.
if not exist "%~dp0rename-last-folder.txt" goto nothing
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the files have their old names back.
if "%RC%"=="1" echo  FAIL: not every file could be renamed back. See the lines above. You can run this file again.
if "%RC%"=="2" echo  NOTHING TO UNDO: nothing was changed.
if "%RC%"=="3" echo  Nothing was changed.
echo  Restart needed: no
echo.
if "%RN_AUTO%"=="0" pause
if "%RC%"=="1" exit /b 1
exit /b 0

:nothing
echo  NOTHING TO UNDO: rename-last-folder.txt is not next to this file. Either the
echo  fix was not run from this folder, or its renaming was already undone.
echo  Nothing was changed.
echo.
if "%RN_AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$auto = $env:RN_AUTO -eq '1'
$note = Join-Path $env:RN_HERE 'rename-last-folder.txt'
$dir = "$(Get-Content -LiteralPath $note | Select-Object -First 1)".Trim()
if (-not $dir -or -not (Test-Path -LiteralPath $dir -PathType Container)) { "  The folder does not exist any more: $dir"; exit 2 }
$logfile = Join-Path $dir 'rename-log.txt'
if (-not (Test-Path -LiteralPath $logfile)) { "  rename-log.txt is not in $dir, so the old names are not known."; exit 2 }
"  Folder: $dir"
# Only the last renaming in the list, and only if it was not undone already
$lines = @(Get-Content -LiteralPath $logfile)
$start = -1
for ($i = 0; $i -lt $lines.Count; $i++) { if ($lines[$i] -like 'Renamed on *') { $start = $i } }
if ($start -lt 0) { '  rename-log.txt holds no renaming.'; exit 2 }
$plan = @()
for ($i = $start + 1; $i -lt $lines.Count; $i++) {
  if ($lines[$i] -like 'Undone on *') { $plan = @(); break }
  $parts = $lines[$i] -split '  ->  ', 2
  if ($parts.Count -ne 2 -or $parts[0] -eq $parts[1]) { continue }
  # a file counts only if it still has the name the fix gave it
  if (Test-Path -LiteralPath (Join-Path $dir $parts[1]) -PathType Leaf) { $plan += [pscustomobject]@{ Old = $parts[0]; New = $parts[1]; Temp = $null } }
}
if (-not $plan) { '  No file in that folder still has a name from the last renaming.'; exit 2 }
''
"  $($plan.Count) files get their old name back. For example:"
foreach ($p in $plan | Select-Object -First 3) { "     $($p.New)   becomes   $($p.Old)" }
''
if (-not $auto) {
  $a = Read-Host '  Rename them back? Type Y and press Enter'
  if ($a -ne 'y') { exit 3 }
}
# Two rounds, so an old name can never bump into a new one
$bad = 0
foreach ($p in $plan) { $t = '~un-' + [guid]::NewGuid().ToString('N') + [IO.Path]::GetExtension($p.New); try { Rename-Item -LiteralPath (Join-Path $dir $p.New) -NewName $t -ErrorAction Stop; $p.Temp = $t } catch { $bad++; "  Could not rename $($p.New) (in use?)" } }
foreach ($p in $plan) { if ($p.Temp) { try { Rename-Item -LiteralPath (Join-Path $dir $p.Temp) -NewName $p.Old -ErrorAction Stop } catch { $bad++; "  Could not rename $($p.New) back to $($p.Old) (is there another file with that name?)"; try { Rename-Item -LiteralPath (Join-Path $dir $p.Temp) -NewName $p.New -ErrorAction Stop } catch {} } } }
"  Renamed back: $($plan.Count - $bad) of $($plan.Count)"
if ($bad) { exit 1 }
"Undone on $(Get-Date -Format 'yyyy-MM-dd HH:mm')  (the old names are back)" | Add-Content -LiteralPath $logfile
Remove-Item -LiteralPath $note -Force -ErrorAction SilentlyContinue
exit 0
