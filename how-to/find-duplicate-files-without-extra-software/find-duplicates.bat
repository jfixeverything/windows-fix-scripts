@echo off
setlocal
title Find duplicate files
rem ------------------------------------------------------------------
rem  Finds files that are exact copies of each other, even when they
rem  have different names, and shows how much space the copies waste.
rem  How: it compares file sizes first, then a fingerprint (hash) of
rem  the content. Two files are listed together only when the
rem  content is identical, byte for byte.
rem  It DELETES NOTHING. It only makes a list, saved on the desktop
rem  as duplicate-files.txt. You decide what to delete.
rem  Hidden folders such as AppData are skipped.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, checks your user folder,
rem  but does not ask or wait.
rem ------------------------------------------------------------------
set "DUPDIR=%USERPROFILE%"
if /i "%~1"=="/auto" goto go
echo.
echo  Which folder should be checked?
echo  Type or paste a path, or just press Enter for your user folder.
echo.
set /p "DUPDIR=  Folder: "
:go
set "DUPDIR=%DUPDIR:"=%"
echo.
echo  Looking for duplicates in %DUPDIR% ...
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: saved on the desktop as duplicate-files.txt. Nothing was deleted.
if not "%RC%"=="0" echo  FAIL: that folder could not be read.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
$dir = $env:DUPDIR
if (-not (Test-Path -LiteralPath $dir)) { exit 1 }
$files = Get-ChildItem -LiteralPath $dir -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 0 }
# only files that share their size with another file can be duplicates
$same = $files | Group-Object Length | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Group }
$groups = $same | ForEach-Object { $h = Get-FileHash -LiteralPath $_.FullName -ErrorAction SilentlyContinue; if ($h) { [pscustomobject]@{ Hash = $h.Hash; File = $_ } } } |
  Group-Object Hash | Where-Object { $_.Count -gt 1 } | Sort-Object { -$_.Group[0].File.Length }
$r = @("Duplicate files in $dir, $(Get-Date -Format 'd MMMM yyyy, HH:mm')", "Files checked: $(@($files).Count)", '')
$waste = 0
foreach ($g in $groups) {
  $len = $g.Group[0].File.Length
  $waste += $len * ($g.Count - 1)
  $r += '  {0} identical files, {1:N1} MB each:' -f $g.Count, ($len / 1MB)
  foreach ($x in $g.Group) { $r += "     $($x.File.FullName)" }
  $r += ''
}
$r += '  Groups of duplicates: {0}     Space the extra copies take: {1:N1} MB' -f @($groups).Count, ($waste / 1MB)
$r
try { $r | Set-Content "$([Environment]::GetFolderPath('Desktop'))\duplicate-files.txt" -Encoding UTF8 -ErrorAction Stop; exit 0 } catch { exit 1 }
