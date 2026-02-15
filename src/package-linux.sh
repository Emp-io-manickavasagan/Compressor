#!/bin/bash
# Create portable Linux package with all dependencies

set -e

echo "=========================================="
echo "Creating Portable Linux Package"
echo "=========================================="

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

if [ ! -f "$PROJECT_ROOT/build/Compressor" ]; then
    echo "Error: Compressor not built. Run ./build.sh first"
    exit 1
fi

# Create portable releases directory
mkdir -p "$PROJECT_ROOT/portable-releases"

# Create package directory
PACKAGE_DIR="$PROJECT_ROOT/portable-releases/Compressor-Linux-Portable"
rm -rf "$PACKAGE_DIR"
mkdir -p "$PACKAGE_DIR/lib"

# Copy executable
cp "$PROJECT_ROOT/build/Compressor" "$PACKAGE_DIR/"

# Detect Qt version and copy Qt libraries
if ldd "$PROJECT_ROOT/build/Compressor" | grep -q "Qt6"; then
    QT_VERSION=6
    QT_LIBS="libQt6Core.so.6 libQt6Gui.so.6 libQt6Widgets.so.6 libQt6DBus.so.6"
else
    QT_VERSION=5
    QT_LIBS="libQt5Core.so.5 libQt5Gui.so.5 libQt5Widgets.so.5 libQt5DBus.so.5"
fi

echo "Copying Qt${QT_VERSION} libraries..."

# Copy Qt libraries
for lib in $QT_LIBS; do
    LIB_PATH=$(ldd "$PROJECT_ROOT/build/Compressor" | grep "$lib" | awk '{print $3}')
    if [ -n "$LIB_PATH" ] && [ -f "$LIB_PATH" ]; then
        cp "$LIB_PATH" "$PACKAGE_DIR/lib/"
    fi
done

# Copy Qt platform plugins
if [ $QT_VERSION -eq 6 ]; then
    QT_PLUGIN_PATH=$(qmake6 -query QT_INSTALL_PLUGINS 2>/dev/null || echo "/usr/lib/x86_64-linux-gnu/qt6/plugins")
else
    QT_PLUGIN_PATH=$(qmake -query QT_INSTALL_PLUGINS 2>/dev/null || echo "/usr/lib/x86_64-linux-gnu/qt5/plugins")
fi

if [ -d "$QT_PLUGIN_PATH/platforms" ]; then
    mkdir -p "$PACKAGE_DIR/plugins/platforms"
    cp "$QT_PLUGIN_PATH/platforms/libqxcb.so" "$PACKAGE_DIR/plugins/platforms/" 2>/dev/null || true
fi

# Copy other dependencies
echo "Copying other dependencies..."
for lib in libzstd.so.1 libicui18n.so.* libicuuc.so.* libicudata.so.* libpcre2-16.so.* libdouble-conversion.so.* libxcb-*.so.*; do
    LIB_PATH=$(ldd "$PROJECT_ROOT/build/Compressor" | grep "$lib" | awk '{print $3}' | head -1)
    if [ -n "$LIB_PATH" ] && [ -f "$LIB_PATH" ]; then
        cp "$LIB_PATH" "$PACKAGE_DIR/lib/" 2>/dev/null || true
    fi
done

# Create launcher script
cat > "$PACKAGE_DIR/Compressor.sh" << 'EOF'
#!/bin/bash
# Portable launcher script

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export LD_LIBRARY_PATH="$SCRIPT_DIR/lib:$LD_LIBRARY_PATH"
export QT_PLUGIN_PATH="$SCRIPT_DIR/plugins"
export QT_QPA_PLATFORM_PLUGIN_PATH="$SCRIPT_DIR/plugins/platforms"

exec "$SCRIPT_DIR/Compressor" "$@"
EOF

chmod +x "$PACKAGE_DIR/Compressor.sh"
chmod +x "$PACKAGE_DIR/Compressor"

# Create README
cat > "$PACKAGE_DIR/README.txt" << 'EOF'
ZSTD Compressor - Portable Linux Version

To run:
  ./Compressor.sh

Or double-click Compressor.sh in your file manager.

This package includes all required libraries and should work
on most modern Linux distributions (Ubuntu 20.04+, Fedora 32+, etc.)

Requirements:
- X11 or Wayland display server
- glibc 2.31 or newer
EOF

# Create archive
echo "Creating archive..."
cd "$PROJECT_ROOT/portable-releases"
tar -czf "Compressor-Linux-Portable.tar.gz" "Compressor-Linux-Portable"
cd "$SCRIPT_DIR"

echo ""
echo "=========================================="
echo "Package Created Successfully!"
echo "=========================================="
echo "Directory: $PACKAGE_DIR/"
echo "Archive: $PROJECT_ROOT/portable-releases/Compressor-Linux-Portable.tar.gz"
echo ""
echo "To test: cd $PACKAGE_DIR && ./Compressor.sh"
echo ""
