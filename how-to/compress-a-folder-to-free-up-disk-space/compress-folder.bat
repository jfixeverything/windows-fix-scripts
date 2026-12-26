@echo off
setlocal
title Compress folder
rem ------------------------------------------------------------------
rem  Makes a folder take less disk space with the compression that is
rem  built into Windows (NTFS). Nothing is deleted or zipped: every
rem  file stays where it is and opens as before.
rem  Works well on documents, text and log files. Photos, videos and
rem  zip files are compressed already and will not shrink.
rem  To undo it later:  compact /u /s:"the folder" /i
rem  No administrator rights needed for your own folders.
rem  Usage: double-click, then drag the folder into the window.
rem  /auto = compresses "Old reports" on the desktop without asking.
rem          Only for testing this file.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "DIR=%USERPROFILE%\Desktop\Old reports"
echo.
echo  Compress a folder
echo.
if "%AUTO%"=="0" set /p "DIR=  Drag the folder into this window, then press Enter: "
set "DIR=%DIR:"=%"
echo.
if not exist "%DIR%\" (
  echo  FAIL: that is not a folder: %DIR%
  echo.
  if "%AUTO%"=="0" pause
  exit /b 1
)
rem --- Never compress Windows itself or the program folders ---
echo "%DIR%\" | findstr /i /b /c:"\"%SystemRoot%\\" /c:"\"%ProgramFiles%\\" /c:"\"%SystemDrive%\\\"" >nul && (
  echo  FAIL: this file does not compress Windows, Program Files or a whole drive.
  echo.
  if "%AUTO%"=="0" pause
  exit /b 1
)
echo  Compressing: %DIR%
echo  (large folders take a few minutes)
echo.
rem --- for undo.bat: note this folder next to this file, unless it was compressed already
set "CF_HERE=%~dp0"
powershell -NoProfile -Command "if (-not ((Get-Item -LiteralPath $env:DIR).Attributes -band [IO.FileAttributes]::Compressed)) { Add-Content -LiteralPath ($env:CF_HERE + 'compress-folders.txt') -Value (Get-Item -LiteralPath $env:DIR).FullName }" >nul 2>&1
compact /c "%DIR%" /q >nul
compact /c /s:"%DIR%" /i /q | findstr /i "total compression"
echo.
rem --- Check: is the folder marked as compressed now? ---
set "RC=1"
powershell -NoProfile -Command "if ((Get-Item -LiteralPath $env:DIR).Attributes -band [IO.FileAttributes]::Compressed) { exit 0 } else { exit 1 }"
if not errorlevel 1 set "RC=0"
if "%RC%"=="0" echo  PASS: the folder is compressed. New files put in it are compressed too.
if "%RC%"=="1" echo  FAIL: the folder could not be compressed. Is the drive NTFS?
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
