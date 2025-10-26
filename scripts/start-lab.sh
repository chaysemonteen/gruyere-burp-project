#!/bin/bash

# CSRF Lab - Quick Start Script
# Starts Gruyere and opens browser

echo "🚀 Starting CSRF Lab Environment..."
echo ""

# Find Gruyere directory
if [ -d "$HOME/csrf-lab/gruyere" ]; then
    GRUYERE_DIR="$HOME/csrf-lab/gruyere"
elif [ -d "./gruyere" ]; then
    GRUYERE_DIR="./gruyere"
else
    echo "❌ Gruyere not found. Please run install-gruyere.sh first"
    exit 1
fi

cd "$GRUYERE_DIR"

# Start Gruyere in background
echo "Starting Gruyere on http://localhost:8008..."
python2 gruyere.py &
GRUYERE_PID=$!

# Wait for server to start
sleep 2

# Check if server is running
if curl -s http://localhost:8008 > /dev/null; then
    echo "✅ Gruyere is running (PID: $GRUYERE_PID)"
    echo ""
    echo "================================================"
    echo "  Lab Environment Ready!"
    echo "================================================"
    echo ""
    echo "Gruyere URL: http://localhost:8008"
    echo "Burp Proxy: 127.0.0.1:8080"
    echo ""
    echo "To stop Gruyere: kill $GRUYERE_PID"
    echo "Or press Ctrl+C"
    echo ""
    
    # Open browser (uncomment your OS)
    # xdg-open http://localhost:8008      # Linux
    # open http://localhost:8008          # macOS
    
    # Keep script running
    wait $GRUYERE_PID
else
    echo "❌ Failed to start Gruyere"
    kill $GRUYERE_PID 2>/dev/null
    exit 1
fi