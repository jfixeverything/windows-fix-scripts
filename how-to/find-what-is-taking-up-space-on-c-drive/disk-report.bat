@echo off
setlocal
title Disk report
rem ------------------------------------------------------------------
rem  Shows what is filling up the C: drive: the biggest folders on C:,
rem  the biggest folders in your own user folder, and your 15 biggest
rem  files. Saves the list as disk-report.txt next to this file.
rem  It only reads sizes. It deletes nothing, changes nothing, and
rem  needs no administrator rights.
rem  Usage: double-click.   /auto = do not wait and do not open the report.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0disk-report.txt"

echo.
echo  Disk report
echo.
echo  This script will:
echo    1. Measure the folders on C: and in your user folder
echo    2. List your 15 biggest files
echo    3. Save the list as disk-report.txt next to this file and open it
echo.
echo  It only reads. Nothing is deleted.
echo.
if "%AUTO%"=="0" pause
echo  Measuring... this can take a few minutes on a full disk.

rem --- The PowerShell lines at the bottom of this file do the measuring ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" > "%OUT%" 2>&1

set "RESULT=FAIL"
find "Biggest folders" "%OUT%" >nul 2>&1
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the report is saved as disk-report.txt next to this file.
if "%RESULT%"=="FAIL" echo  FAIL: the report could not be made. Open disk-report.txt to see the error.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" start "" notepad "%OUT%"
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

#POWERSHELL-PART#
$ErrorActionPreference = 'SilentlyContinue'
function Size($n) { if ($n -ge 1GB) { '{0,8:N1} GB' -f ($n / 1GB) } else { '{0,8:N0} MB' -f ($n / 1MB) } }
function Folders($root) {
  Get-ChildItem $root -Directory -Force | Where-Object { -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) } | ForEach-Object {
    $s = (Get-ChildItem $_.FullName -Recurse -Force -File | Measure-Object Length -Sum).Sum
    [pscustomobject]@{ Bytes = [long]$s; Path = $_.FullName }
  } | Sort-Object Bytes -Descending | Select-Object -First 10 | ForEach-Object { "  $(Size $_.Bytes)   $($_.Path)" }
}
$v = Get-Volume -DriveLetter C
"Disk report, made on $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
""
"Drive C:  $([math]::Round(($v.Size - $v.SizeRemaining) / 1GB, 1)) GB used, $([math]::Round($v.SizeRemaining / 1GB, 1)) GB free of $([math]::Round($v.Size / 1GB, 1)) GB"
""
"Biggest folders on C:"
Folders 'C:\'
""
"Biggest folders in your user folder ($env:USERPROFILE)"
Folders $env:USERPROFILE
""
"Your 15 biggest files"
Get-ChildItem $env:USERPROFILE -Recurse -Force -File | Sort-Object Length -Descending | Select-Object -First 15 | ForEach-Object { "  $(Size $_.Length)   $($_.FullName)" }
""
"Notes"
"  Folders that Windows does not let you read are counted only as far as"
"  they can be read, so Windows and Program Files can be bigger than shown."
"  The Windows folder can also show more than it really uses, because"
"  some of its files are stored once but listed in two places."
"  Nothing was deleted. Decide for yourself what you no longer need."
