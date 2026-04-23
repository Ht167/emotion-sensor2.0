@echo off
title Emotion Detection 2.0
echo.
echo  ============================================================
echo   EMOTION DETECTION 2.0 -- Startup
echo  ============================================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python is not installed or not in PATH.
    echo  Please install Python 3.8+ from https://python.org
    pause
    exit /b 1
)

REM Install dependencies if needed
echo  [INFO] Checking dependencies...
pip install -r requirements.txt --quiet >nul 2>&1

echo  [INFO] Starting server...
echo  [INFO] Open http://localhost:8000 in your browser
echo  [INFO] Press Ctrl+C to stop
echo.

python server.py
pause
