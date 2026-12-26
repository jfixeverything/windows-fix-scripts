@echo off
setlocal
title Create a D: drive
rem ------------------------------------------------------------------
rem  Splits the C: drive: takes free space from the end of C: and turns
rem  it into a new, empty drive D: for your files.
rem  Your files on C: stay where they are. Still: back up anything you
rem  cannot afford to lose before you change partitions.
rem  Usage: double-click.   /auto = no questions, use the suggested size.
rem ------------------------------------------------------------------
set "SIZE_GB=10"
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"

net session >nul 2>&1
if not errorlevel 1 goto isadmin
echo  Asking for administrator rights...
if "%AUTO%"=="1" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '/auto' -Verb RunAs -Wait"
if "%AUTO%"=="0" powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:isadmin
set "LOG=%~dp0create-d-drive-log.txt"
set "DP=%TEMP%\create-d-drive.txt"
echo [%date% %time%] started > "%LOG%"

echo.
echo  Create a D: drive from free space on C:
echo.

rem --- Stop if the letter D is already taken ---
if not exist D:\ goto dfree
vol D: >nul 2>&1
:dtaken
echo  STOP: the letter D is already in use on this PC. Nothing was changed.
echo  If D: is your DVD drive, give the DVD drive another letter first
echo  (Disk Management, right-click it, Change Drive Letter and Paths).
echo result STOP-D-IN-USE >> "%LOG%"
goto end
:dfree
powershell -NoProfile -Command "if (Get-CimInstance Win32_Volume -Filter \"DriveLetter='D:'\") { exit 1 }" >nul 2>&1
if errorlevel 1 goto dtaken

rem --- Show how much room there is, then ask for the size ---
echo  Free space on C: right now:
powershell -NoProfile -Command "$v = Get-Volume -DriveLetter C; '   {0:N1} GB free of {1:N1} GB' -f ($v.SizeRemaining/1GB), ($v.Size/1GB)"
rem --- Ask Windows how much it can take from the end of C: (files that cannot be moved set the limit) ---
set "MAX_GB=0"
for /f %%i in ('powershell -NoProfile -Command "$p = Get-Partition -DriveLetter C; [math]::Floor(($p.Size - (Get-PartitionSupportedSize -DriveLetter C).SizeMin) / 1GB)"') do set "MAX_GB=%%i"
echo  The most Windows can take from C: right now: %MAX_GB% GB
echo.
if %MAX_GB% LSS 1 (
  echo  STOP: there is not enough movable free space on C: to make a new drive.
  echo  Free up space on C: first, then run this file again. Nothing was changed.
  echo result STOP-NO-SPACE >> "%LOG%"
  goto end
)
rem --- Suggested size: half of what is possible, so C: keeps room to breathe ---
set /a HALF=MAX_GB/2
if %HALF% LSS 1 set "HALF=1"
if %SIZE_GB% GTR %HALF% set "SIZE_GB=%HALF%"
if "%AUTO%"=="0" set /p "SIZE_GB=  How big should D: be, in GB? Press Enter for %SIZE_GB%: "
set /a SIZE_MB=SIZE_GB*1024 2>nul
if %SIZE_MB% LSS 1024 (
  echo  STOP: "%SIZE_GB%" is not a usable size. Type a whole number, 1 or more.
  echo result STOP-BAD-SIZE >> "%LOG%"
  goto end
)
if %SIZE_GB% GTR %MAX_GB% (
  echo  STOP: %SIZE_GB% GB is more than the %MAX_GB% GB Windows can take from C:. Nothing was changed.
  echo result STOP-TOO-BIG >> "%LOG%"
  goto end
)
echo.
echo  This script will:
echo    1. Shrink C: by %SIZE_GB% GB (your files on C: are not touched)
echo    2. Create a new partition in that free space
echo    3. Format it as NTFS, name it Data, and give it the letter D
echo.
if "%AUTO%"=="0" pause

rem --- The five diskpart commands that do the work ---
> "%DP%" echo select volume C
>>"%DP%" echo shrink desired=%SIZE_MB%
>>"%DP%" echo create partition primary
>>"%DP%" echo format fs=ntfs label="Data" quick
>>"%DP%" echo assign letter=D
echo  Working... this takes up to a minute.
diskpart /s "%DP%" >> "%LOG%" 2>&1
set "DPERR=%errorlevel%"
del "%DP%" >nul 2>&1

echo.
if exist D:\ (
  echo  PASS: drive D: is ready. Open This PC to see it.
  echo result PASS >> "%LOG%"
) else (
  echo  FAIL: D: was not created ^(diskpart code %DPERR%^). See create-d-drive-log.txt
  echo  next to this file. The usual reason: Windows cannot free that much
  echo  space at the end of C:. Run it again with a smaller size.
  echo result FAIL >> "%LOG%"
)
echo  Restart needed: no

:end
echo.
if "%AUTO%"=="0" pause
if exist D:\ exit /b 0
exit /b 1
