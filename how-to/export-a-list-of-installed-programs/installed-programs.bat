@echo off
setlocal
title Installed programs
rem ------------------------------------------------------------------
rem  Writes a list of all installed programs to your desktop:
rem    installed-programs.txt  - easy to read and to print
rem    installed-programs.csv  - opens in Excel, with version, publisher
rem                              and install date
rem  Handy before you reinstall Windows or move to a new PC.
rem  It reads the same list that "Programs and Features" shows.
rem  It only reads. Nothing on the PC is changed or uninstalled.
rem  No administrator rights needed.
rem  Usage: double-click.   /auto = same, but does not wait at the end.
rem ------------------------------------------------------------------
echo.
echo  List of installed programs
echo.
rem --- The PowerShell lines at the bottom of this file do the work ---
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ((Get-Content -Raw '%~f0') -split '#POWERSHELL-PART#')[2]"
set "RC=%errorlevel%"
echo.
if "%RC%"=="0" echo  PASS: both lists are on your desktop.
if not "%RC%"=="0" echo  FAIL: the lists could not be written.
echo  Restart needed: no
echo.
if /i not "%~1"=="/auto" pause
exit /b %RC%

#POWERSHELL-PART#
# The three places where Windows keeps the "Programs and Features" list
$keys = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
$list = Get-ItemProperty $keys -ErrorAction SilentlyContinue |
  Where-Object { $_.DisplayName -and -not $_.SystemComponent -and -not $_.ParentKeyName } |
  Select-Object @{n='Name';e={$_.DisplayName}}, @{n='Version';e={$_.DisplayVersion}}, Publisher,
                @{n='Installed';e={ if ($_.InstallDate -match '^\d{8}$') { $_.InstallDate.Insert(6,'-').Insert(4,'-') } }} |
  Sort-Object Name, Version -Unique
$desk = [Environment]::GetFolderPath('Desktop')
$text = @("Installed programs on $env:COMPUTERNAME, $(Get-Date -Format 'd MMMM yyyy')", "$($list.Count) programs", '')
$text += $list | ForEach-Object { ('{0}   {1}' -f $_.Name, $_.Version).TrimEnd() }
try {
  $text | Set-Content "$desk\installed-programs.txt" -Encoding UTF8 -ErrorAction Stop
  $list | Export-Csv "$desk\installed-programs.csv" -NoTypeInformation -Encoding UTF8 -ErrorAction Stop
} catch { exit 1 }
$list | Select-Object -First 12 | ForEach-Object { "    $($_.Name)" }
if ($list.Count -gt 12) { "    ... and $($list.Count - 12) more" }
''
"  Programs found: $($list.Count)"
exit 0
