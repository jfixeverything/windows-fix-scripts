@echo off
setlocal
title PC specs
rem ------------------------------------------------------------------
rem  Collects the specifications of this PC (model, processor, memory,
rem  graphics, disks, Windows version) and saves them as pc-specs.txt
rem  next to this file.
rem  It only reads information. No administrator rights needed, nothing
rem  is changed or installed, nothing is sent anywhere.
rem  Usage: double-click.   /auto = do not wait and do not open the report.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "OUT=%~dp0pc-specs.txt"

echo.
echo  PC specs
echo.
echo  This script will:
echo    1. Read the model, processor, memory, graphics, disks and Windows version
echo    2. Save them as pc-specs.txt next to this file
echo    3. Open the report in Notepad
echo.
if "%AUTO%"=="0" pause
echo  Reading... this takes a few seconds.

rem --- The PowerShell lines at the bottom of this file do the reading ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]" > "%OUT%" 2>&1

set "RESULT=FAIL"
find "Processor" "%OUT%" >nul 2>&1
if not errorlevel 1 set "RESULT=PASS"
echo.
if "%RESULT%"=="PASS" echo  PASS: the report is saved as pc-specs.txt next to this file.
if "%RESULT%"=="FAIL" echo  FAIL: the report could not be made. Open pc-specs.txt to see the error.
echo  Restart needed: no
echo.
if "%AUTO%"=="0" start "" notepad "%OUT%"
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1

#POWERSHELL-PART#
$cs   = Get-CimInstance Win32_ComputerSystem
$os   = Get-CimInstance Win32_OperatingSystem
$bios = Get-CimInstance Win32_BIOS
$cpu  = Get-CimInstance Win32_Processor | Select-Object -First 1
$ram  = @(Get-CimInstance Win32_PhysicalMemory)
$ver  = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
"PC specs, made on $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
""
"PC"
"  Maker and model : $($cs.Manufacturer) $($cs.Model)"
"  Serial number   : $($bios.SerialNumber)"
"  BIOS version    : $($bios.SMBIOSBIOSVersion)"
""
"Windows"
"  Edition         : $($os.Caption) ($($os.OSArchitecture))"
"  Version         : $($ver.DisplayVersion), build $($os.BuildNumber).$($ver.UBR)"
"  Installed on    : $($os.InstallDate.ToString('yyyy-MM-dd'))"
""
"Processor"
"  Name            : $($cpu.Name.Trim())"
"  Cores, threads  : $($cpu.NumberOfCores) cores, $($cpu.NumberOfLogicalProcessors) threads"
""
"Memory (RAM)"
"  Installed       : $([math]::Round($cs.TotalPhysicalMemory / 1GB, 1)) GB"
foreach ($m in $ram) { "  Module          : $([math]::Round($m.Capacity / 1GB)) GB, $($m.Speed) MHz, slot $($m.DeviceLocator)" }
""
"Graphics"
foreach ($g in Get-CimInstance Win32_VideoController) { "  Card            : $($g.Name), $($g.CurrentHorizontalResolution) x $($g.CurrentVerticalResolution)" }
""
"Disks"
foreach ($disk in Get-PhysicalDisk) { "  Disk            : $($disk.FriendlyName), $([math]::Round($disk.Size / 1GB)) GB, type $($disk.MediaType), health $($disk.HealthStatus)" }
foreach ($v in Get-Volume | Where-Object { $_.DriveLetter -and $_.DriveType -eq 'Fixed' }) { "  Drive $($v.DriveLetter):        : $([math]::Round($v.SizeRemaining / 1GB, 1)) GB free of $([math]::Round($v.Size / 1GB, 1)) GB" }
