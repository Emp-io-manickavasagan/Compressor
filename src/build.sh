#!/bin/bash
# Portable build script for Linux

set -e

echo "=========================================="
echo "Building Portable Compressor for Linux"
echo "=========================================="

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Check for required tools
command -v cmake >/dev/null 2>&1 || { echo "Error: cmake not found. Install with: sudo apt install cmake"; exit 1; }

# Detect Qt version
if pkg-config --exists Qt6Core; then
    echo "Found Qt6"
    QT_VERSION=6
elif pkg-config --exists Qt5Core; then
    echo "Found Qt5"
    QT_VERSION=5
else
    echo "Error: Qt not found. Install with:"
    echo "  sudo apt install qt6-base-dev libzstd-dev"
    echo "  OR"
    echo "  sudo apt install qt5-default libzstd-dev"
    exit 1
fi

# Check for ZSTD
if ! pkg-config --exists libzstd; then
    echo "Error: libzstd not found. Install with: sudo apt install libzstd-dev"
    exit 1
fi

# Clean and create build directory
cd "$PROJECT_ROOT"
rm -rf build
mkdir -p build
cd build

# Configure with Release mode for optimization
cmake -DCMAKE_BUILD_TYPE=Release ../src

# Build
make -j$(nproc)

echo ""
echo "=========================================="
echo "Build Complete!"
echo "=========================================="
echo "Executable: build/Compressor"
echo ""
echo "To create portable package:"
echo "  cd src && ./package-linux.sh"
echo ""
