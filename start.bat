@echo off
setlocal enabledelayedexpansion

echo.
echo ========================================
echo    VividFlow App - Quick Start
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed. Please install Node.js v18+ from https://nodejs.org
    exit /b 1
)

echo [OK] Node.js is installed: 
node --version

echo.
echo [1/4] Installing dependencies...
call npm install
if errorlevel 1 (
    echo [ERROR] Failed to install dependencies
    exit /b 1
)

echo [OK] Dependencies installed successfully

echo.
echo [2/4] Building React app...
call npm run build
if errorlevel 1 (
    echo [ERROR] Failed to build
    exit /b 1
)

echo [OK] Build successful

echo.
echo [3/4] Checking TypeScript...
call npm run lint
if errorlevel 1 (
    echo [WARNING] TypeScript check failed, but continuing...
)

echo [OK] TypeScript check complete

echo.
echo ========================================
echo    Starting Production Server...
echo ========================================
echo.
echo Server will run at: http://localhost:3000
echo API Health Check: http://localhost:3000/api/health
echo API Config: http://localhost:3000/api/config
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run start
