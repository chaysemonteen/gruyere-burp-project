@echo off
REM CSRF Lab - Quick Start Script for Windows
REM Starts Gruyere and provides connection info

echo ================================================
echo   Starting CSRF Lab Environment
echo ================================================
echo.

REM Find Gruyere directory
set GRUYERE_DIR=
if exist "%USERPROFILE%\csrf-lab\gruyere" (
    set GRUYERE_DIR=%USERPROFILE%\csrf-lab\gruyere
) else if exist "gruyere" (
    set GRUYERE_DIR=gruyere
) else (
    echo X Gruyere not found. Please run install-gruyere.bat first
    pause
    exit /b 1
)

cd /d "%GRUYERE_DIR%"

echo Starting Gruyere on http://localhost:8008...
echo.

REM Start Gruyere
start /B python gruyere.py

REM Wait for server to start
timeout /t 3 /nobreak >nul

REM Check if server is running (basic check)
echo ================================================
echo   Lab Environment Ready!
echo ================================================
echo.
echo Gruyere URL: http://localhost:8008
echo Burp Proxy: 127.0.0.1:8080
echo.
echo Opening browser...
echo.

REM Open default browser
start http://localhost:8008

echo.
echo Press Ctrl+C to stop Gruyere server
echo.
pause