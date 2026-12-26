@echo off
setlocal
title Shutdown timer
rem ------------------------------------------------------------------
rem  Makes this PC shut down or restart by itself after a number of
rem  minutes, or cancels a timer that is running.
rem  It only uses the Windows "shutdown" command. No administrator
rem  rights needed, nothing is installed, no settings are changed.
rem  Usage: double-click.   /auto = shut down in 60 minutes, no questions.
rem ------------------------------------------------------------------
set "AUTO=0"
if /i "%~1"=="/auto" set "AUTO=1"
set "LOG=%~dp0shutdown-timer-log.txt"
set "PICK=1"
set "MIN=60"
set "RESULT=FAIL"

echo.
echo  Shutdown timer
echo.
echo    1 = Shut down after a number of minutes
echo    2 = Restart after a number of minutes
echo    3 = Cancel a timer that is running
echo.
if "%AUTO%"=="1" goto settimer
choice /c 123 /n /m "  Press 1, 2 or 3: "
set "PICK=%errorlevel%"
if "%PICK%"=="3" goto cancel
set /p "MIN=  After how many minutes? Press Enter for 60: "

:settimer
set /a SEC=MIN*60 2>nul
if not defined SEC set "SEC=0"
if %SEC% LSS 60 goto badnumber
set "MODE=/s"
set "WORD=shut down"
if "%PICK%"=="2" set "MODE=/r"
if "%PICK%"=="2" set "WORD=restart"

rem --- This one line is the whole trick: /s = shut down, /r = restart, /t = seconds to wait ---
shutdown %MODE% /t %SEC% /c "Timer set by shutdown-timer.bat. To cancel it, run the file again and press 3."
if errorlevel 1 goto refused
set "RESULT=PASS"
echo.
echo  PASS: this PC will %WORD% in %MIN% minutes, at about:
powershell -NoProfile -Command "'   ' + (Get-Date).AddMinutes(%MIN%).ToString('HH:mm')"
echo  Save your work before then. To cancel, run this file again and press 3.
goto done

:cancel
rem --- /a = abort the timer ---
shutdown /a
if errorlevel 1 goto nothing
set "RESULT=PASS"
echo.
echo  PASS: the timer is cancelled. This PC will stay on.
goto done

:nothing
set "RESULT=PASS"
echo.
echo  No timer was running, so there was nothing to cancel.
goto done

:refused
echo.
echo  FAIL: Windows refused. Most likely a timer is already running.
echo  Run this file again and press 3 to cancel it, then set a new one.
goto done

:badnumber
echo.
echo  STOP: "%MIN%" is not a usable number of minutes. Type a whole number, 1 or more.

:done
echo [%date% %time%] choice %PICK%, minutes %MIN%, result %RESULT% >> "%LOG%"
echo.
if "%AUTO%"=="0" pause
if "%RESULT%"=="PASS" exit /b 0
exit /b 1
