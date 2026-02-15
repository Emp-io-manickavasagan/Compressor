# Distribution Guide - ZSTD Compressor Portable

This guide explains how to distribute the portable application to end users.

## What You Have

After running the build and package scripts, you'll have:

### Linux
- `portable-releases/Compressor-Linux-Portable.tar.gz` - Ready to distribute (23 MB)
- Contains all Qt libraries and dependencies
- Works on most modern Linux distributions (Ubuntu 20.04+, Fedora 32+, Debian 11+, etc.)

### Windows
- `portable-releases/Compressor-Windows-Portable/` folder
- Zip this folder for distribution
- Contains all DLLs and dependencies
- Works on Windows 10/11 (64-bit)

## Distribution Methods

### 1. Direct Download (Recommended)
Upload the archives to:
- Your website
- GitHub Releases
- Google Drive / Dropbox
- File hosting services

### 2. GitHub Release
```bash
# Create a release on GitHub
git tag v1.0.0
git push origin v1.0.0

# Upload these files as release assets:
# - Compressor-Linux-Portable.tar.gz
# - Compressor-Windows-Portable.zip
```

### 3. Cloud Storage
Upload to Google Drive, OneDrive, or Dropbox and share the link.

## User Instructions

### For Linux Users

1. Download `Compressor-Linux-Portable.tar.gz`
2. Extract: `tar -xzf Compressor-Linux-Portable.tar.gz`
3. Run: `cd Compressor-Linux-Portable && ./Compressor.sh`

Or double-click `Compressor.sh` in file manager.

### For Windows Users

1. Download `Compressor-Windows-Portable.zip`
2. Extract the ZIP file
3. Double-click `Compressor.exe`

If missing DLL errors occur, install Visual C++ Redistributable:
https://aka.ms/vs/17/release/vc_redist.x64.exe

## System Requirements

### Linux
- glibc 2.31+ (Ubuntu 20.04+, Fedora 32+, Debian 11+)
- X11 or Wayland display server
- ~50 MB disk space

### Windows
- Windows 10 or 11 (64-bit)
- ~30 MB disk space
- Visual C++ Redistributable (usually pre-installed)

## Testing Before Distribution

### Linux
```bash
# Extract to temp location
mkdir /tmp/test
cd /tmp/test
tar -xzf ~/path/to/Compressor-Linux-Portable.tar.gz
cd Compressor-Linux-Portable
./Compressor.sh
```

### Windows
1. Extract to a clean folder
2. Run Compressor.exe
3. Test compression and decompression
4. Check on a fresh Windows installation if possible

## File Sizes

- Linux portable: ~23 MB (compressed)
- Windows portable: ~15-25 MB (depends on Qt version)

## License Considerations

This application uses:
- Qt (LGPL/GPL) - Dynamically linked, compliant
- ZSTD (BSD/GPLv2 dual license) - Permissive
- Your code (specify your license)

You can distribute this freely. Consider adding a LICENSE file.

## Troubleshooting for Users

### Linux: "Permission denied"
```bash
chmod +x Compressor.sh
./Compressor.sh
```

### Linux: "Library not found"
The package includes all libraries. If issues occur:
- Check glibc version: `ldd --version`
- Minimum required: glibc 2.31

### Windows: "VCRUNTIME140.dll missing"
Install Visual C++ Redistributable:
https://aka.ms/vs/17/release/vc_redist.x64.exe

### Windows: "Qt6Core.dll missing"
Re-run `package-windows.bat` to ensure all DLLs are copied.

## Building from Source

If users want to build from source, they can:

### Linux
```bash
./install-deps-linux.sh
./build.sh
```

### Windows
See `install-deps-windows.txt` for setup instructions, then:
```bash
build.bat
```

## Version Updates

When releasing new versions:
1. Update version in `CMakeLists.txt`
2. Rebuild: `./build.sh` or `build.bat`
3. Repackage: `./package-linux.sh` or `package-windows.bat`
4. Update release notes
5. Upload new archives

## Support

Provide users with:
- This README
- System requirements
- Download links
- Contact information for issues
