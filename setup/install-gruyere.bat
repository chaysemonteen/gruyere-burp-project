@echo off
REM CSRF Lab - Gruyere Installation Script for Windows
REM Usage: Double-click this file or run from cmd

echo ================================================
echo   CSRF Lab - Google Gruyere Setup
echo ================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo X Python not found. Please install Python 2.7
    echo   Download from: https://www.python.org/downloads/
    pause
    exit /b 1
)

REM Create lab directory
set LAB_DIR=%USERPROFILE%\csrf-lab
if not exist "%LAB_DIR%" mkdir "%LAB_DIR%"
cd /d "%LAB_DIR%"

echo Lab directory: %LAB_DIR%
echo.

REM Check if Gruyere is already downloaded
if not exist "gruyere-code.zip" (
    echo Downloading Google Gruyere...
    echo Please download manually from:
    echo https://google-gruyere.appspot.com/gruyere-code.zip
    echo.
    echo Save it to: %LAB_DIR%
    echo Then run this script again.
    pause
    exit /b 1
)

REM Extract Gruyere
if not exist "gruyere" (
    echo Extracting Gruyere...
    powershell -command "Expand-Archive -Path 'gruyere-code.zip' -DestinationPath '.' -Force"
    echo Extraction complete
) else (
    echo Gruyere already extracted
)

cd gruyere

echo.
echo ================================================
echo   Setup Complete!
echo ================================================
echo.
echo To start Gruyere:
echo   cd %LAB_DIR%\gruyere
echo   python gruyere.py
echo.
echo Then open: http://localhost:8008
echo.
echo To use with Burp Suite:
echo   1. Configure browser proxy to 127.0.0.1:8080
echo   2. Start Burp Suite
echo   3. Access Gruyere through proxied browser
echo.
echo ================================================
echo.
echo Press any key to start Gruyere now...
pause >nul

python gruyere.py