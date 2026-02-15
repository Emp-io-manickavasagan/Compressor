#!/bin/bash
# Install dependencies for building on Linux

echo "=========================================="
echo "Installing Build Dependencies"
echo "=========================================="

# Detect distribution
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
else
    echo "Cannot detect Linux distribution"
    exit 1
fi

case $DISTRO in
    ubuntu|debian|linuxmint|pop)
        echo "Detected Debian/Ubuntu-based system"
        sudo apt update
        sudo apt install -y cmake build-essential libzstd-dev
        
        # Try Qt6 first, fallback to Qt5
        if sudo apt install -y qt6-base-dev 2>/dev/null; then
            echo "Installed Qt6"
        else
            echo "Qt6 not available, installing Qt5"
            sudo apt install -y qt5-default qtbase5-dev || sudo apt install -y qtbase5-dev
        fi
        ;;
        
    fedora|rhel|centos)
        echo "Detected Fedora/RHEL-based system"
        sudo dnf install -y cmake gcc-c++ libzstd-devel
        
        # Try Qt6 first, fallback to Qt5
        if sudo dnf install -y qt6-qtbase-devel 2>/dev/null; then
            echo "Installed Qt6"
        else
            echo "Qt6 not available, installing Qt5"
            sudo dnf install -y qt5-qtbase-devel
        fi
        ;;
        
    arch|manjaro)
        echo "Detected Arch-based system"
        sudo pacman -Sy --noconfirm cmake base-devel zstd qt6-base
        ;;
        
    opensuse*)
        echo "Detected openSUSE"
        sudo zypper install -y cmake gcc-c++ libzstd-devel qt6-base-devel
        ;;
        
    *)
        echo "Unsupported distribution: $DISTRO"
        echo "Please manually install: cmake, g++, libzstd-dev, qt6-base-dev (or qt5)"
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "Dependencies Installed Successfully!"
echo "=========================================="
echo "You can now run: ./build.sh"
echo ""
