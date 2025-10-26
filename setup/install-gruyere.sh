#!/bin/bash

# CSRF Lab - Gruyere Installation Script
# Usage: chmod +x install-gruyere.sh && ./install-gruyere.sh

echo "================================================"
echo "  CSRF Lab - Google Gruyere Setup"
echo "================================================"
echo ""

# Check if Python is installed
if ! command -v python2 &> /dev/null && ! command -v python &> /dev/null; then
    echo "❌ Python not found. Please install Python 2.7"
    exit 1
fi

# Create lab directory
LAB_DIR="$HOME/csrf-lab"
mkdir -p "$LAB_DIR"
cd "$LAB_DIR"

echo "📁 Lab directory: $LAB_DIR"
echo ""

# Download Gruyere if not already present
if [ ! -f "gruyere-code.zip" ]; then
    echo "📥 Downloading Google Gruyere..."
    curl -L -o gruyere-code.zip "https://google-gruyere.appspot.com/gruyere-code.zip"
    
    if [ $? -ne 0 ]; then
        echo "❌ Download failed. Please download manually from:"
        echo "   https://google-gruyere.appspot.com/"
        exit 1
    fi
    echo "✅ Download complete"
else
    echo "✅ Gruyere already downloaded"
fi

# Extract Gruyere
if [ ! -d "gruyere" ]; then
    echo "📦 Extracting Gruyere..."
    unzip -q gruyere-code.zip
    echo "✅ Extraction complete"
else
    echo "✅ Gruyere already extracted"
fi

cd gruyere

# Check Python version
echo ""
echo "🐍 Checking Python version..."
python2 --version 2>/dev/null || python --version

echo ""
echo "================================================"
echo "  Setup Complete!"
echo "================================================"
echo ""
echo "To start Gruyere:"
echo "  cd $LAB_DIR/gruyere"
echo "  python2 gruyere.py"
echo "  (or: python gruyere.py)"
echo ""
echo "Then open: http://localhost:8008"
echo ""
echo "To use with Burp Suite:"
echo "  1. Configure browser proxy to 127.0.0.1:8080"
echo "  2. Start Burp Suite"
echo "  3. Access Gruyere through proxied browser"
echo ""
echo "================================================"