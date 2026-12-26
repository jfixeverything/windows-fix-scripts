@echo off
setlocal
title SSD TRIM check
rem ------------------------------------------------------------------
rem  Checks whether TRIM is switched on, and switches it on if not.
rem  TRIM is how Windows tells an SSD which data is deleted. Without
rem  it the SSD slowly gets slower at writing.
rem  It also lists your drives and says which of them are SSDs.
rem  It changes one setting only:  fsutil behavior set
rem  DisableDeleteNotify NTFS 0   (0 means TRIM is on).
rem  No data on any drive is touched.
rem  Needs administrator rights (it asks for them).
rem  Usage: double-click.   /auto = same, but does not wait at the end.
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
echo  Drives in this PC:
powershell -NoProfile -Command "Get-PhysicalDisk | Sort-Object DeviceId | ForEach-Object { '   {0,-34} {1,-12} {2,6:N0} GB' -f $_.FriendlyName, $_.MediaType, ($_.Size / 1GB) }"
echo.
set "NOW=off"
fsutil behavior query DisableDeleteNotify | find "NTFS DisableDeleteNotify = 0" >nul && set "NOW=on"
echo  TRIM is now: %NOW%
if "%NOW%"=="on" goto check
echo.
echo  Switching TRIM on...
rem  (for undo.bat: note that TRIM was off before; first run only)
if not exist "%~dp0trim-before.txt" >"%~dp0trim-before.txt" echo NTFS DisableDeleteNotify 1
fsutil behavior set DisableDeleteNotify NTFS 0 >nul
:check
set "RC=1"
fsutil behavior query DisableDeleteNotify | find "NTFS DisableDeleteNotify = 0" >nul && set "RC=0"
echo.
if "%RC%"=="0" echo  PASS: TRIM is on. Windows trims SSDs by itself, about once a week.
if "%RC%"=="1" echo  FAIL: TRIM could not be switched on.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" pause
exit /b %RC%
