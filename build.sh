#!/bin/bash

# Build script for WinBee Electron App
# Supports both Docker and Podman

set -e

echo "======================================"
echo "WinBee Electron App - Build Script"
echo "======================================"
echo ""

# Detect if podman or docker is available
if command -v podman &> /dev/null; then
    CONTAINER_CMD="podman"
    echo "Using Podman for build..."
elif command -v docker &> /dev/null; then
    CONTAINER_CMD="docker"
    echo "Using Docker for build..."
else
    echo "Error: Neither Docker nor Podman is installed!"
    echo "Please install Docker or Podman to continue."
    exit 1
fi

echo ""
echo "Step 1: Building Docker image..."
echo "--------------------------------------"
$CONTAINER_CMD build -t winbee-electron-builder .

echo ""
echo "Step 2: Creating output directory..."
echo "--------------------------------------"
mkdir -p dist

echo ""
echo "Step 3: Running build container..."
echo "--------------------------------------"
$CONTAINER_CMD run --rm \
    -v "$(pwd)/dist:/output" \
    winbee-electron-builder

echo ""
echo "======================================"
echo "Build Complete!"
echo "======================================"
echo ""
echo "Output files location: ./dist/"
echo ""

if [ -d "./dist" ]; then
    echo "Built files:"
    echo "--------------------------------------"
    ls -lh ./dist/
    echo ""

    # Find and highlight .exe files
    EXE_FILES=$(find ./dist -name "*.exe" 2>/dev/null)
    if [ -n "$EXE_FILES" ]; then
        echo "Windows Executables (.exe):"
        echo "--------------------------------------"
        echo "$EXE_FILES"
        echo ""
        echo "You can now run these .exe files on Windows!"
    else
        echo "Note: No .exe files found yet. Check ./dist/ directory for build output."
    fi
fi

echo ""
echo "To rebuild, run: ./build.sh"
echo "Or use: $CONTAINER_CMD build ."
