@echo off
setlocal
title Undo: List files
rem ------------------------------------------------------------------
rem  UNDO-KIND: remove-created
rem  The list files file changes nothing on the PC. It only writes two
rem  lists, file-list.txt and file-list.csv, into the folder you chose.
rem  This file deletes those two lists again, in every folder noted in
rem  file-list-folders.txt (which the list file saved next to itself).
rem  It deletes no other file. If that note is not there, it changes
rem  nothing: delete the two lists by hand in that case.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "WF_LIST=%~dp0file-list-folders.txt"

echo.
echo  Undo: List all files in a folder
echo.
if exist "%WF_LIST%" goto havefile
echo  NOTHING TO UNDO: file-list-folders.txt is not next to this file.
echo  The list file was not run from this folder, or it was already undone.
echo  If you still have a file-list.txt and file-list.csv somewhere, you can
echo  delete those two files by hand. No other file was ever changed.
echo.
if "%AUTO%"=="0" pause
exit /b 0
:havefile
echo  This script will delete file-list.txt and file-list.csv in every
echo  folder where the list file saved them (noted in file-list-folders.txt).
echo  Only these two list files are deleted. Your own files stay as they are.
echo.
if "%AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file delete the lists ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the lists are deleted. Nothing else was changed.
if "%RC%"=="2" echo  NOTHING TO UNDO: the lists are not in those folders any more.
if not "%RC%"=="0" if not "%RC%"=="2" echo  FAIL: a list could not be deleted. Close it in Notepad or Excel and try again.
echo  Restart needed: no
rem  (the note is used up; rename it so a second run does nothing)
if "%RC%"=="0" move /y "%WF_LIST%" "%WF_LIST%.undone" >nul
if "%RC%"=="2" move /y "%WF_LIST%" "%WF_LIST%.undone" >nul
echo.
if "%AUTO%"=="0" pause
if "%RC%"=="0" exit /b 0
if "%RC%"=="2" exit /b 0
exit /b 1

#POWERSHELL-PART#
$dirs = @(Get-Content -LiteralPath $env:WF_LIST -Encoding UTF8 | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -Unique)
$removed = 0; $left = 0
foreach ($d in $dirs) {
  foreach ($n in 'file-list.txt', 'file-list.csv') {
    $f = "$d\$n"
    if (-not (Test-Path -LiteralPath $f -PathType Leaf)) { continue }
    # only delete it if it starts the way the list file writes it
    $first = [string](Get-Content -LiteralPath $f -TotalCount 1 -Encoding UTF8)
    if ($n -eq 'file-list.txt') { $ours = $first.StartsWith('Files in ') } else { $ours = $first.StartsWith('"Name","Folder","Size KB","Modified"') }
    if (-not $ours) { "  left alone, not made by the list file: $f"; continue }
    Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue
    if (Test-Path -LiteralPath $f) { $left++; "  could not delete: $f" } else { $removed++; "  deleted: $f" }
  }
}
if ($left -gt 0) { exit 1 }
if ($removed -eq 0) { exit 2 }
exit 0
