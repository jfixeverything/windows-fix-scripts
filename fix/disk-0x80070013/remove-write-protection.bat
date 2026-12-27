@echo off
setlocal
title Fix: Write-protected 0x80070013
rem ------------------------------------------------------------------
rem  Fixes "The disk is write-protected" (error 0x80070013) on a
rem  USB stick, SD card or external drive that has no lock switch,
rem  or whose switch is already unlocked.
rem  Windows can mark a whole disk as read-only. This script asks
rem  for the drive letter and clears that mark with the Windows
rem  tool diskpart:
rem      select volume X
rem      attributes disk clear readonly
rem  Then it tests the drive by writing and deleting a tiny file.
rem  The drive letter is noted in write-protect-backup.txt next to
rem  this file, so undo.bat can set the mark again.
rem  It does not format or erase anything.
rem  Usage: double-click.   /auto X = no questions, drive X.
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
set "DRV=%~2"
if "%AUTO%"=="1" if not defined DRV set "DRV=E"
echo.
echo  This script clears the read-only mark from one drive.
echo  It does not format or erase anything.
echo.
if "%AUTO%"=="0" set /p DRV= Type the letter of the write-protected drive and press Enter: 
set "DRV=%DRV:~0,1%"
if /i "%DRV%"=="%SystemDrive:~0,1%" (echo  That is the Windows drive. Nothing changed. & set "RC=1" & goto report)
if not exist %DRV%:\ (echo  Drive %DRV%: was not found. Nothing changed. & set "RC=1" & goto report)
(echo select volume %DRV%& echo attributes disk clear readonly) > "%TEMP%\wp-clear.txt"
diskpart /s "%TEMP%\wp-clear.txt" >nul
del "%TEMP%\wp-clear.txt" >nul 2>&1
echo %DRV%>"%~dp0write-protect-backup.txt"
set "RC=1"
echo test> %DRV%:\write-test.tmp && set "RC=0"
del %DRV%:\write-test.tmp >nul 2>&1
:report
echo.
if "%RC%"=="0" echo  PASS: drive %DRV%: can be written to again.
if "%RC%"=="1" echo  FAIL: drive %DRV%: is still write-protected. Check its lock switch.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
