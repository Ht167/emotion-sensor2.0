#!/bin/bash
echo ""
echo "  ============================================================"
echo "   EMOTION DETECTION 2.0 -- Startup"
echo "  ============================================================"
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "  [ERROR] Python3 is not installed."
    echo "  Please install Python 3.8+ first."
    exit 1
fi

# Install dependencies
echo "  [INFO] Checking dependencies..."
pip3 install -r requirements.txt --quiet 2>/dev/null

echo "  [INFO] Starting server..."
echo "  [INFO] Open http://localhost:8000 in your browser"
echo "  [INFO] Press Ctrl+C to stop"
echo ""

python3 server.py
