@echo off
setlocal
title Undo: Compress folder
rem ------------------------------------------------------------------
rem  UNDO-KIND: restore
rem  Takes the Windows (NTFS) compression off again from the folders
rem  that fix.bat compressed. It reads which folders from
rem  compress-folders.txt next to this file. No file is deleted or
rem  moved; the files only take their full disk space again, so the
rem  drive needs that much free space. Files in those folders that
rem  were compressed before the fix are uncompressed too.
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "CF_AUTO=0"
if /i "%~1"=="/auto" set "CF_AUTO=1"
set "CF_HERE=%~dp0"

echo.
echo  Undo: take the compression off again
echo.
if not exist "%~dp0compress-folders.txt" goto nothing
echo  This script will uncompress the folders that the fix compressed.
echo  They are listed in compress-folders.txt next to this file:
echo.
type "%~dp0compress-folders.txt"
echo.
echo  No file is deleted or moved. The files take their full disk space again.
echo  (large folders take a few minutes)
echo.
if "%CF_AUTO%"=="0" pause

rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: the folders are not compressed any more.
if "%RC%"=="1" echo  FAIL: not everything could be uncompressed. Is there enough free space on the drive?
if "%RC%"=="2" echo  NOTHING TO UNDO: the listed folders do not exist any more. Nothing was changed.
echo  Restart needed: no
echo.
if "%CF_AUTO%"=="0" pause
if "%RC%"=="1" exit /b 1
exit /b 0

:nothing
echo  NOTHING TO UNDO: compress-folders.txt is not next to this file. Either the
echo  fix did not compress a folder from here, or that was already undone.
echo  Nothing was changed.
echo.
if "%CF_AUTO%"=="0" pause
exit /b 0

#POWERSHELL-PART#
$list = Join-Path $env:CF_HERE 'compress-folders.txt'
$dirs = @(Get-Content -LiteralPath $list | ForEach-Object { $_.Trim().TrimEnd('\') } | Where-Object { $_ } | Select-Object -Unique)
$todo = @($dirs | Where-Object { Test-Path -LiteralPath $_ -PathType Container })
if (-not $todo) { Remove-Item -LiteralPath $list -Force -ErrorAction SilentlyContinue; exit 2 }
$flag = [IO.FileAttributes]::Compressed
$bad = 0
foreach ($d in $todo) {
  & compact.exe /u "/s:$d" /i /q | Out-Null
  & compact.exe /u "$d" /q | Out-Null
  # check: the folder and everything in it must be uncompressed now
  $left = @(Get-ChildItem -LiteralPath $d -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.Attributes -band $flag }).Count
  if ((Get-Item -LiteralPath $d).Attributes -band $flag) { $left++ }
  if ($left) { $bad++; "  Still compressed ($left items): $d" } else { "  Uncompressed: $d" }
}
if ($bad) { exit 1 }
Remove-Item -LiteralPath $list -Force -ErrorAction SilentlyContinue
exit 0
