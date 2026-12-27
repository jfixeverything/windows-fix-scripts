@echo off
setlocal
title Fix: Drive error 0x80070570
rem ------------------------------------------------------------------
rem  Fixes "The file or directory is corrupted and unreadable"
rem  (error 0x80070570) on a USB stick, SD card or external drive.
rem  The file system on the drive has errors. This script asks
rem  for the drive letter and runs the Windows disk check on it:
rem      chkdsk X: /f /x
rem  /f repairs what it finds, /x closes open files on that drive
rem  first. Nothing is formatted.
rem  A repair may move damaged pieces of files into a folder
rem  called found.000 on that drive.
rem  It refuses the Windows drive: check that one from Windows
rem  itself, with a restart.
rem  A disk repair cannot be undone, so undo.bat has nothing to do.
rem  Usage: double-click.   /auto = no questions, drive E.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = do not wait for key presses.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "DRV=E"
echo.
echo  This script runs the Windows disk check on one drive and repairs its file system.
echo  Nothing is formatted.
echo.
if "%AUTO%"=="0" set /p DRV= Type the letter of the drive and press Enter: 
set "DRV=%DRV:~0,1%"
set "RC=1"
if /i "%DRV%"=="%SystemDrive:~0,1%" (echo  That is the Windows drive. Nothing changed. & goto report)
if not exist %DRV%:\ (echo  Drive %DRV%: was not found. Nothing changed. & goto report)
echo.
echo  Checking drive %DRV%: ... this can take a while on a large drive.
chkdsk %DRV%: /f /x > "%TEMP%\chkdsk-out.txt" 2>&1
set "CK=%errorlevel%"
findstr /i /c:"found no problems" /c:"made corrections" /c:"No further action" "%TEMP%\chkdsk-out.txt"
if %CK% LSS 2 set "RC=0"
del "%TEMP%\chkdsk-out.txt" >nul 2>&1
:report
echo.
if "%RC%"=="0" echo  PASS: the disk check on drive %DRV%: finished. The file system is in order.
if "%RC%"=="1" echo  FAIL: the disk check did not finish cleanly.
echo  Now open the drive again.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
