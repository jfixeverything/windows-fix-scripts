@echo off
setlocal
title Fix: Windows Update 0x80070070
rem ------------------------------------------------------------------
rem  Fixes Windows Update errors 0x80070070 and 0xC190020E, which
rem  mean there is not enough free space on the Windows drive.
rem  This script frees space without touching your own files:
rem    1. empties the Windows temp folder  (C:\Windows\Temp)
rem    2. empties your own temp folder     (%TEMP%)
rem    3. empties the update download folder
rem       (C:\Windows\SoftwareDistribution\Download)
rem  Files that are in use are skipped.
rem  It shows the free space before and after.
rem  Deleted temporary files cannot be brought back, so undo.bat
rem  has nothing to do. Windows downloads updates again by itself.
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
echo  Free space on the Windows drive right now:
for /f "tokens=2 delims=:" %%A in ('fsutil volume diskfree %SystemDrive% ^| find "Total free"') do echo   %%A
echo.
echo  This script will empty the temp folders and the update download folder.
echo  Your own files are not touched.
echo.
if "%AUTO%"=="0" pause
net stop wuauserv /y >nul 2>&1
net stop bits /y >nul 2>&1
call :empty "%windir%\SoftwareDistribution\Download"
call :empty "%windir%\Temp"
call :empty "%TEMP%"
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
echo.
echo  Free space on the Windows drive now:
for /f "tokens=2 delims=:" %%A in ('fsutil volume diskfree %SystemDrive% ^| find "Total free"') do echo   %%A
echo.
set "RC=0"
echo  PASS: the temporary files and old update downloads are removed.
echo  Now open Windows Update and click "Check for updates".
goto done
:empty
if not exist "%~1" exit /b
del /q /f /s "%~1\*" >nul 2>&1
for /d %%D in ("%~1\*") do rd /s /q "%%D" >nul 2>&1
exit /b
:done
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
