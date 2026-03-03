#!/bin/bash

echo ""
echo "========================================"
echo "   VividFlow App - Quick Start"
echo "========================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "[ERROR] Node.js is not installed. Please install Node.js v18+ from https://nodejs.org"
    exit 1
fi

echo "[OK] Node.js is installed:"
node --version

echo ""
echo "[1/4] Installing dependencies..."
npm install || { echo "[ERROR] Failed to install dependencies"; exit 1; }
echo "[OK] Dependencies installed successfully"

echo ""
echo "[2/4] Building React app..."
npm run build || { echo "[ERROR] Failed to build"; exit 1; }
echo "[OK] Build successful"

echo ""
echo "[3/4] Checking TypeScript..."
npm run lint || echo "[WARNING] TypeScript check had issues, but continuing..."
echo "[OK] TypeScript check complete"

echo ""
echo "========================================"
echo "   Starting Production Server..."
echo "========================================"
echo ""
echo "Server will run at: http://localhost:3000"
echo "API Health Check: http://localhost:3000/api/health"
echo "API Config: http://localhost:3000/api/config"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

npm run start
