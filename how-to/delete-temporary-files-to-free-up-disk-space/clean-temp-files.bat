@echo off
setlocal
title Clean temporary files
rem ------------------------------------------------------------------
rem  Frees disk space: deletes temporary files that are older than one
rem  day from your Temp folder and from the Windows Temp folder, and
rem  offers to empty the Recycle Bin.
rem  It shows the sizes first and asks before it deletes anything.
rem  Files younger than one day are left alone, because a program that
rem  is running right now may still need them.
rem  Usage: double-click.   /auto = no questions, temporary files only.
rem ------------------------------------------------------------------
set "CT_AUTO=0"
if /i "%~1"=="/auto" set "CT_AUTO=1"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%CT_AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%CT_AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
echo.
echo  Clean temporary files
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: finished.
if not "%RC%"=="0" echo  FAIL: something went wrong, see the lines above.
echo  Restart needed: no
echo.
if "%CT_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$ErrorActionPreference = 'SilentlyContinue'
$auto   = $env:CT_AUTO -eq '1'
$cut    = (Get-Date).AddDays(-1)
$places = @("$env:LOCALAPPDATA\Temp", "$env:windir\Temp")
function Old($p) { Get-ChildItem $p -Recurse -Force -File | Where-Object { $_.LastWriteTime -lt $cut } }
function MB($n) { '{0,8:N0} MB' -f ($n / 1MB) }
$before = (Get-Volume -DriveLetter C).SizeRemaining
$bin = (New-Object -ComObject Shell.Application).Namespace(10).Items()
$binSize = 0; foreach ($i in $bin) { $binSize += [long]$i.ExtendedProperty('Size') }
'  Found:'
foreach ($p in $places) { "   $(MB ((Old $p | Measure-Object Length -Sum).Sum))   temporary files older than one day in $p" }
"   $(MB $binSize)   in the Recycle Bin ($($bin.Count) items)"
''
if (-not $auto) {
  $a = Read-Host '  Delete the temporary files? Type Y and press Enter'
  if ($a -ne 'y') { '  Nothing was deleted.'; exit 0 }
}
foreach ($p in $places) {
  Old $p | Remove-Item -Force
  Get-ChildItem $p -Recurse -Force -Directory | Sort-Object { $_.FullName.Length } -Descending | Where-Object { -not (Get-ChildItem $_.FullName -Force) } | Remove-Item -Force
}
'  Temporary files deleted. Files that are in use were skipped.'
if (-not $auto -and $bin.Count -gt 0) {
  ''
  $a = Read-Host '  Also empty the Recycle Bin? This cannot be undone. Type Y and press Enter'
  if ($a -eq 'y') { Clear-RecycleBin -Force; '  Recycle Bin emptied.' } else { '  Recycle Bin left as it is.' }
}
''
$after = (Get-Volume -DriveLetter C).SizeRemaining
"  Space freed: $(MB ($after - $before)).  Free on C: now: $([math]::Round($after / 1GB, 1)) GB"
exit 0
