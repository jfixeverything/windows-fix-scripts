@echo off
setlocal
title Startup programs
rem ------------------------------------------------------------------
rem  Lists the programs that start with Windows for your user account
rem  and lets you switch each one off or back on.
rem  It uses the same on/off mark as the Startup tab in Task Manager,
rem  so nothing is deleted or uninstalled and every change can be undone.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = no questions, switch all of them off.
rem ------------------------------------------------------------------
set "SP_AUTO=0"
if /i "%~1"=="/auto" set "SP_AUTO=1"
rem --- Where the on/off marks from before the first change are saved, for the undo file ---
set "SP_BEFORE=%~dp0startup-before.txt"

echo.
echo  Startup programs
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: done. The change counts from the next time you sign in.
if not "%RC%"=="0" echo  FAIL: a change could not be saved.
echo  Restart needed: no
echo.
if "%SP_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$ap  = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved'
$items = @()
foreach ($n in (Get-Item $run).GetValueNames()) { if ($n) { $items += [pscustomobject]@{ Name = $n; From = 'registry'; Key = "$ap\Run" } } }
foreach ($f in Get-ChildItem ([Environment]::GetFolderPath('Startup')) -File -ErrorAction SilentlyContinue) { if ($f.Name -ne 'desktop.ini') { $items += [pscustomobject]@{ Name = $f.Name; From = 'Startup folder'; Key = "$ap\StartupFolder" } } }
function IsOn($i) { $k = Get-Item $i.Key -ErrorAction SilentlyContinue; $b = if ($k) { $k.GetValue($i.Name) }; -not ($b -and ($b[0] -band 1)) }
function Turn($i, $on) {
  if (-not (Test-Path $i.Key)) { New-Item $i.Key -Force | Out-Null }
  $first = if ($on) { 2 } else { 3 }
  Set-ItemProperty $i.Key -Name $i.Name -Value ([byte[]](@($first) + @(0) * 11)) -Type Binary
}
function Show { $n = 0; foreach ($i in $items) { $n++; $s = if (IsOn $i) { 'on ' } else { 'OFF' }; "   $n  [$s]  $($i.Name)   ($($i.From))" } }
if (-not $items) { '  Nothing starts with Windows for your user account.'; exit 0 }
# Save how each one was set before the first change, next to this file, so the undo file can put it back (an existing save is kept)
if ($env:SP_BEFORE -and -not (Test-Path -LiteralPath $env:SP_BEFORE)) { $items | ForEach-Object { $k = Get-Item $_.Key -ErrorAction SilentlyContinue; $b = if ($k) { $k.GetValue($_.Name) }; '{0}|{1}|{2}' -f $(if ($b) { ($b | ForEach-Object { $_.ToString('X2') }) -join '' } else { 'ABSENT' }), (Split-Path $_.Key -Leaf), $_.Name } | Set-Content -LiteralPath $env:SP_BEFORE -Encoding UTF8 -ErrorAction SilentlyContinue }
if ($env:SP_AUTO -eq '1') { foreach ($i in $items) { Turn $i $false }; Show; if ($items | Where-Object { IsOn $_ }) { exit 1 }; exit 0 }
while ($true) {
  '  These start with Windows when you sign in:'; ''; Show; ''
  $a = Read-Host '  Type a number to switch it off or on, or just press Enter to finish'
  if (-not $a) { break }
  $x = 0
  if ([int]::TryParse($a, [ref]$x) -and $x -ge 1 -and $x -le $items.Count) { $i = $items[$x - 1]; Turn $i (-not (IsOn $i)) } else { '  That number is not in the list.' }
  ''
}
exit 0
