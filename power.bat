@echo off
:menu
title Power Profile
cls
echo ======================================
echo        Power Scheme Import Tool
echo ======================================
echo.
echo (P) Power Saver Profile
echo (H) High Performance Profile
echo (U) Ultimate Performance Profile
echo (Q) Quit
echo.
:choice
set /p c=Please choose which option: 

if /i "%c%"=="P" goto saver
if /i "%c%"=="H" goto high
if /i "%c%"=="U" goto ultimate
if /i "%c%"=="Q" exit
goto choice

:saver
title Power Saver Profile
cls
echo Importing Power Saver profile...
powercfg -import "%~dp0PowerSaver.pow" >nul 2>&1
if %errorlevel% neq 0 (
    echo Failed to import Power Saver profile. Please make sure PowerSaver.pow is in the same folder.
) else (
    echo Power Saver profile imported successfully.
)
echo.
pause
goto menu

:high
title High Performance Profile
cls
echo Importing High Performance profile...
powercfg -import "%~dp0HighPerformance.pow" >nul 2>&1
if %errorlevel% neq 0 (
    echo Failed to import High Performance profile. Please make sure HighPerformance.pow is in the same folder.
) else (
    echo High Performance profile imported successfully.
)
echo.
pause
goto menu

:ultimate
title Ultimate Performance Profile
cls
echo Enabling Ultimate Performance mode...
echo.

:: First try importing your .pow file
powercfg -import "%~dp0UltimatePerformance.pow" >nul 2>&1
if %errorlevel% neq 0 (
    echo Could not import UltimatePerformance.pow, trying to enable built-in Ultimate Performance plan...
    :: Enable Ultimate Performance mode even on unsupported editions
    powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
)

:: Set Ultimate Performance as active
for /f "tokens=2 delims=: " %%a in ('powercfg -list ^| findstr /i "Ultimate Performance"') do (
    set planid=%%a
)
if defined planid (
    powercfg -setactive %planid%
    echo Ultimate Performance plan activated successfully!
) else (
    echo Failed to activate Ultimate Performance plan.
)

echo.
pause
goto menu
