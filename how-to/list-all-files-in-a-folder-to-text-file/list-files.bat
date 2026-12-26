@echo off
setlocal
title List files
rem ------------------------------------------------------------------
rem  Makes a list of all files in a folder: name, folder, size and
rem  date. It saves the list in that folder twice:
rem    file-list.txt  to read or print
rem    file-list.csv  to open in Excel as a table
rem  It only reads. No file is changed, moved or deleted.
rem  No administrator rights needed.
rem  Usage: double-click.
rem  /auto = no questions: lists Documents\Invoices with subfolders.
rem          Only meant for testing this file.
rem ------------------------------------------------------------------
set "LF_AUTO=0"
if /i "%~1"=="/auto" set "LF_AUTO=1"
rem  (for undo.bat: the lines at the bottom note the chosen folder in
rem   file-list-folders.txt next to this file)
set "LF_HERE=%~dp0"

echo.
echo  List all files in a folder
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the list is saved in that folder as file-list.txt and file-list.csv.
if "%RC%"=="1" echo  FAIL: the list could not be saved. See the lines above.
echo  Restart needed: no
echo.
if "%LF_AUTO%"=="0" pause
exit /b %RC%

#POWERSHELL-PART#
$auto = $env:LF_AUTO -eq '1'
if ($auto) { $dir = "$env:USERPROFILE\Documents\Invoices"; $sub = $true }
else {
  $dir = (Read-Host '  Folder (drag it into this window, or type its path)').Trim('"', ' ')
  if (-not $dir -or -not (Test-Path -LiteralPath $dir -PathType Container)) { ''; '  STOP: that folder does not exist. Nothing was done.'; exit 2 }
  $sub = (Read-Host '  Include the subfolders too? Type Y or N and press Enter') -eq 'y'
}
$root = (Get-Item -LiteralPath $dir).FullName.TrimEnd('\')
$own = "$root\file-list.txt", "$root\file-list.csv"
$files = @(Get-ChildItem -LiteralPath $root -File -Recurse:$sub -ErrorAction SilentlyContinue | Where-Object { $own -notcontains $_.FullName } | Sort-Object DirectoryName, Name)
if (-not $files) { ''; '  STOP: there are no files in that folder. Nothing was done.'; exit 2 }
$rows = foreach ($f in $files) {
  $rel = $f.DirectoryName.Substring($root.Length).TrimStart('\'); if (-not $rel) { $rel = '(this folder)' }
  [pscustomobject]@{ Name = $f.Name; Folder = $rel; 'Size KB' = [math]::Ceiling($f.Length / 1KB); Modified = $f.LastWriteTime.ToString('yyyy-MM-dd HH:mm') }
}
$mb = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1MB, 1)
try {
  $rows | Export-Csv -LiteralPath $own[1] -NoTypeInformation -Encoding UTF8 -ErrorAction Stop
  @("Files in $root", "Made on $(Get-Date -Format 'yyyy-MM-dd HH:mm')   $($files.Count) files, $mb MB", '') + (($rows | Format-Table -AutoSize | Out-String -Width 200).Trim("`r", "`n") -split "`r?`n") | Set-Content -LiteralPath $own[0] -Encoding UTF8 -ErrorAction Stop
} catch { ''; "  $($_.Exception.Message)"; exit 1 }
# for undo.bat: remember in which folder the two lists were saved
Add-Content -LiteralPath ($env:LF_HERE + 'file-list-folders.txt') -Value $root -Encoding UTF8 -ErrorAction SilentlyContinue
''
"  Listed: $($files.Count) files, $mb MB in total"
if (-not $auto) { Start-Process notepad $own[0] }
exit 0
