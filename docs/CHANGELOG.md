# Changelog

All notable changes to this project will be documented in this file.

## [1.0.0] - 2024-02-15

### Added
- Initial release of C++ Qt version
- Converted from Python tkinter to C++ Qt
- ZSTD compression with level 19 (maximum compression)
- Multi-threaded compression using all CPU cores
- Separate tabs for compression and decompression
- Real-time progress logging with statistics
- File browser integration with auto-naming
- Cross-platform build system (CMake)
- Portable packaging for Linux and Windows
- Complete documentation suite

### Features
- Compression ratio: typically 10-30% of original size
- Compression speed: 50-200 MB/s (CPU dependent)
- Decompression speed: 150-600 MB/s
- Non-blocking UI with threaded operations
- Automatic output file naming
- Detailed statistics (size, ratio, speed, time)

### Platforms
- Linux: Ubuntu 20.04+, Fedora 32+, Debian 11+, Arch, openSUSE
- Windows: Windows 10/11 (64-bit)

### Documentation
- README.md - Main documentation
- USER-GUIDE.md - End-user guide
- BUILD-SUMMARY.md - Complete build summary
- DISTRIBUTION.md - Distribution guide
- QUICK-START.txt - Quick reference
- PROJECT-STRUCTURE.md - Project organization

### Build System
- CMake 3.16+ with Qt6/Qt5 support
- Automatic dependency detection
- Static linking support for Windows
- Portable packaging scripts

## [0.1.0] - Original Python Version

### Features
- Python tkinter GUI
- ZSTD compression level 19
- Basic compression and decompression
- Simple file browser

---

## Version Numbering

This project uses [Semantic Versioning](https://semver.org/):
- MAJOR version for incompatible API changes
- MINOR version for new functionality in a backwards compatible manner
- PATCH version for backwards compatible bug fixes
