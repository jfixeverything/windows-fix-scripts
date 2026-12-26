@echo off
setlocal
title Rename many files
rem ------------------------------------------------------------------
rem  Renames all files in one folder to a name of your choice plus a
rem  number: Holiday-001.jpg, Holiday-002.jpg, and so on, oldest file
rem  first. The file type (.jpg, .pdf) stays as it is.
rem  It shows a preview and asks before it renames anything, and it
rem  saves a list of the old and new names in the folder.
rem  Files in subfolders and hidden files are not touched.
rem  No administrator rights needed.
rem  Usage: double-click.
rem  /auto = no questions: renames Documents\Photos to Holiday-001...
rem          Only meant for testing this file.
rem ------------------------------------------------------------------
set "RN_AUTO=0"
if /i "%~1"=="/auto" set "RN_AUTO=1"
rem --- for undo.bat: the folder that gets renamed is noted next to this file
set "RN_HERE=%~dp0"

echo.
echo  Rename many files at once
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the files are renamed. The old names are in rename-log.txt in that folder.
if "%RC%"=="1" echo  FAIL: not every file could be renamed. See the lines above.
echo  Restart needed: no
echo.
if "%RN_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$auto = $env:RN_AUTO -eq '1'
if ($auto) { $dir = "$env:USERPROFILE\Documents\Photos"; $name = 'Holiday' }
else {
  $dir = (Read-Host '  Folder (drag it into this window, or type its path)').Trim('"', ' ')
  if (-not $dir -or -not (Test-Path -LiteralPath $dir -PathType Container)) { ''; '  STOP: that folder does not exist. Nothing was changed.'; exit 2 }
  $name = (Read-Host '  New name for the files').Trim()
  if (-not $name -or $name.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0) { ''; '  STOP: that name is empty or has a character Windows does not allow. Nothing was changed.'; exit 2 }
}
$files = @(Get-ChildItem -LiteralPath $dir -File | Where-Object { $_.Name -ne 'rename-log.txt' } | Sort-Object LastWriteTime, Name)
if (-not $files) { ''; '  STOP: there are no files in that folder. Nothing was changed.'; exit 2 }
$digits = [Math]::Max(3, "$($files.Count)".Length)
$plan = @(); $n = 0
foreach ($f in $files) { $n++; $plan += [pscustomobject]@{ File = $f; New = ('{0}-{1}{2}' -f $name, "$n".PadLeft($digits, '0'), $f.Extension) } }
''
"  $($files.Count) files, oldest first. For example:"
foreach ($p in $plan | Select-Object -First 3) { "     $($p.File.Name)   becomes   $($p.New)" }
''
if (-not $auto) {
  $a = Read-Host '  Rename them? Type Y and press Enter'
  if ($a -ne 'y') { '  Nothing was changed.'; exit 2 }
}
# Two rounds, so a new name can never bump into an old one
$bad = 0; $log = @("Renamed on $(Get-Date -Format 'yyyy-MM-dd HH:mm')  (old name  ->  new name)")
foreach ($p in $plan) { $p | Add-Member Temp ("~rn-" + [guid]::NewGuid().ToString('N') + $p.File.Extension); try { Rename-Item -LiteralPath $p.File.FullName -NewName $p.Temp -ErrorAction Stop } catch { $p.Temp = $null; $bad++; "  Could not rename $($p.File.Name) (in use?)" } }
foreach ($p in $plan) { if ($p.Temp) { try { Rename-Item -LiteralPath (Join-Path $dir $p.Temp) -NewName $p.New -ErrorAction Stop; $log += "$($p.File.Name)  ->  $($p.New)" } catch { $bad++; "  Could not rename $($p.File.Name)" } } }
$log | Add-Content -LiteralPath (Join-Path $dir 'rename-log.txt')
# for undo.bat: which folder was renamed last
if ($env:RN_HERE) { Set-Content -LiteralPath (Join-Path $env:RN_HERE 'rename-last-folder.txt') -Value (Get-Item -LiteralPath $dir).FullName -ErrorAction SilentlyContinue }
"  Renamed: $($plan.Count - $bad) of $($plan.Count)"
if ($bad) { exit 1 } else { exit 0 }
