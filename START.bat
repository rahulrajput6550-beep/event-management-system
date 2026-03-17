@echo off
echo =====================================================
echo   EVENT MANAGEMENT SYSTEM — Setup Script
echo =====================================================
echo.

:: Check if .env file has been filled in
findstr /C:"PASTE_YOUR" .env >nul 2>&1
if %errorlevel%==0 (
    echo [WARNING] You still have unfilled placeholders in your .env file!
    echo Please open .env and replace all PASTE_YOUR_... values with your actual keys.
    echo.
    pause
    exit /b 1
)

echo [1/3] Installing dependencies...
call npm install
echo.

echo [2/3] Renaming app title to Event Management System...
:: This is handled via package.json name already set
echo Done.
echo.

echo [3/3] Starting development server...
echo.
echo =====================================================
echo   App will open at: http://localhost:3000
echo =====================================================
echo.
call npm run dev
