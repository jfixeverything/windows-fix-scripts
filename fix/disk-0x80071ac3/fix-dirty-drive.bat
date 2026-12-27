@echo off
setlocal
title Fix: Disk error 0x80071AC3
rem ------------------------------------------------------------------
rem  Fixes error 0x80071AC3, "The operation could not be completed
rem  because the volume is dirty", when you copy files to a USB
rem  stick, SD card or external drive.
rem  "Dirty" means Windows has marked the drive as needing a check,
rem  usually after it was pulled out without Safely Remove.
rem  This script:
rem    1. looks at every drive letter for that mark
rem    2. runs the Windows disk check (chkdsk /f) on each marked
rem       drive, which repairs the file system and clears the mark
rem  The Windows drive itself cannot be checked while Windows runs;
rem  for that one the check is scheduled for the next restart.
rem  A disk repair cannot be undone, so undo.bat has nothing to do.
rem  Close any open files on the drive first.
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
echo.
echo  Drives that Windows has marked as dirty:
set "LIST="
for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do call :look %%D
if not defined LIST echo    (none)
if defined LIST echo   %LIST%
echo.
echo  This script will run the Windows disk check on those drives.
echo.
if "%AUTO%"=="0" pause
set "RC=0"
set "BOOT=no"
for %%D in (%LIST%) do call :check %%D
echo.
if "%RC%"=="0" echo  PASS: no drive is marked dirty any more.
if "%RC%"=="0" if "%BOOT%"=="yes" echo  The Windows drive will be checked at the next restart.
if "%RC%"=="1" echo  FAIL: a drive is still marked dirty. It may be failing or write-protected.
echo  Now copy your files again.
goto done
:look
fsutil dirty query %1: 2>nul | find "is Dirty" >nul && set "LIST=%LIST% %1:"
exit /b
:check
if /i "%1"=="%SystemDrive%" goto sysdrive
echo.
echo  Checking drive %1 ...
chkdsk %1 /f /x >nul
fsutil dirty query %1 | find "is Dirty" >nul && set "RC=1"
exit /b
:sysdrive
echo y| chkdsk %1 /f >nul
set "BOOT=yes"
exit /b
:done
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
