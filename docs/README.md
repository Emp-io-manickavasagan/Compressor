# ZSTD Compressor - Portable Application

High efficiency file compression tool using Zstandard with Qt GUI.
Fully portable - runs on Windows and Linux without installation!

## 📁 Project Structure

```
Compressor_v5.3/
│
├── src/                    # Source code and build scripts
│   ├── compressor.h
│   ├── compressor.cpp
│   ├── main.cpp
│   ├── CMakeLists.txt
│   ├── build.sh
│   ├── build.bat
│   ├── package-linux.sh
│   ├── package-windows.bat
│   └── install-deps-linux.sh
│
├── portable-releases/      # Ready-to-distribute portable apps
│   ├── Compressor-Linux-Portable.tar.gz (23 MB)
│   ├── Compressor-Linux-Portable/
│   └── Installation guides
│
├── docs/                   # All documentation
│   ├── INDEX.md
│   ├── USER-GUIDE.md
│   ├── BUILD-SUMMARY.md
│   └── ... (all other docs)
│
├── build/                  # Build output (generated)
│   └── Compressor
│
└── README.md              # This file (project overview)
```

## 🚀 Quick Start

### For End Users

**Linux:**
```bash
cd portable-releases
tar -xzf Compressor-Linux-Portable.tar.gz
cd Compressor-Linux-Portable
./Compressor.sh
```

**Windows:**
1. Extract `Compressor-Windows-Portable.zip`
2. Double-click `Compressor.exe`

See `portable-releases/INSTALL-LINUX.txt` or `INSTALL-WINDOWS.txt` for details.

### For Developers

**Build from source:**
```bash
cd src
./install-deps-linux.sh  # Linux only
./build.sh               # or build.bat on Windows
./package-linux.sh       # Create portable package
```

See `docs/BUILD-SUMMARY.md` for complete build instructions.

## 📚 Documentation

All documentation is in the `docs/` folder:

- **docs/INDEX.md** - Documentation navigator (start here!)
- **docs/USER-GUIDE.md** - How to use the application
- **docs/BUILD-SUMMARY.md** - How to build from source
- **docs/DISTRIBUTION.md** - How to distribute
- **docs/QUICK-START.txt** - Quick reference

## ✨ Features

- ZSTD level 19 compression (maximum compression ratio)
- Multi-threaded (uses all CPU cores)
- Professional Qt GUI
- Real-time progress logging
- No installation required
- Works on Windows 10/11 and Linux

## 📦 Distribution

Ready-to-distribute packages are in `portable-releases/`:
- **Linux**: `Compressor-Linux-Portable.tar.gz` (23 MB)
- **Windows**: `Compressor-Windows-Portable/` (after building)

## 📄 License

MIT License - See `docs/LICENSE`

## 🔗 Quick Links

- Source Code: `src/`
- Portable Apps: `portable-releases/`
- Documentation: `docs/`
- User Guide: `docs/USER-GUIDE.md`
- Build Guide: `docs/BUILD-SUMMARY.md`
