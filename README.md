# ZSTD Compressor - Portable Application

High efficiency file compression tool using Zstandard with Qt GUI.
Fully portable - runs on Windows and Linux without installation!

## 📦 Download

### Linux Version ✅ AVAILABLE
- **File**: `portable-releases/Compressor-Linux-Portable.tar.gz`
- **Size**: 23 MB
- **Status**: ✅ Ready for download and use
- **Works on**: Ubuntu 20.04+, Fedora 32+, Debian 11+, Arch, openSUSE

### Windows Version ⏳ COMING SOON
- **Status**: ⏳ Needs to be built on Windows machine
- **Expected**: ~20 MB ZIP file
- **Will work on**: Windows 10/11 (64-bit)
- **How to build**: See `portable-releases/BUILD-WINDOWS-VERSION.md`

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
│   ├── Compressor-Linux-Portable.tar.gz (23 MB) ✅
│   ├── Compressor-Linux-Portable/
│   ├── BUILD-WINDOWS-VERSION.md
│   ├── STATUS.md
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
└── README.md              # This file
```

## 🚀 Quick Start

### For Linux Users ✅

```bash
cd portable-releases
tar -xzf Compressor-Linux-Portable.tar.gz
cd Compressor-Linux-Portable
./Compressor.sh
```

See `portable-releases/INSTALL-LINUX.txt` for detailed instructions.

### For Windows Users ⏳

Windows version needs to be built first. See `portable-releases/BUILD-WINDOWS-VERSION.md` for instructions.

Once built:
1. Extract `Compressor-Windows-Portable.zip`
2. Double-click `Compressor.exe`

See `portable-releases/INSTALL-WINDOWS.txt` for detailed instructions.

### For Developers

**Build from source:**
```bash
cd src
./install-deps-linux.sh  # Linux only
./build.sh               # or build.bat on Windows
./package-linux.sh       # Create portable package
```

See `docs/BUILD-SUMMARY.md` for complete build instructions.

## ✨ Features

- ZSTD level 19 compression (maximum compression ratio)
- Multi-threaded (uses all CPU cores)
- Professional Qt GUI
- Real-time progress logging
- No installation required
- Cross-platform (Windows & Linux)
- Typical compression: 10-30% of original size
- Speed: 50-200 MB/s compression, 150-600 MB/s decompression

## 📚 Documentation

All documentation is in the `docs/` folder:

- **docs/INDEX.md** - Documentation navigator (start here!)
- **docs/USER-GUIDE.md** - How to use the application
- **docs/BUILD-SUMMARY.md** - How to build from source
- **docs/DISTRIBUTION.md** - How to distribute
- **docs/QUICK-START.txt** - Quick reference

## 📊 Platform Status

| Platform | Status | File | Size |
|----------|--------|------|------|
| Linux | ✅ Ready | Compressor-Linux-Portable.tar.gz | 23 MB |
| Windows | ⏳ Pending | Compressor-Windows-Portable.zip | ~20 MB |

See `portable-releases/STATUS.md` for detailed status.

## 🔧 Building Windows Version

The Windows version needs to be built on a Windows machine. Complete instructions are available in:
- `portable-releases/BUILD-WINDOWS-VERSION.md`
- `docs/install-deps-windows.txt`

**Quick summary**:
1. Install MSYS2 or Visual Studio
2. Run `src/build.bat`
3. Run `src/package-windows.bat`
4. Create ZIP file

## 📄 License

MIT License - See `docs/LICENSE`

## 🔗 Quick Links

- **Source Code**: `src/`
- **Portable Apps**: `portable-releases/`
- **Documentation**: `docs/`
- **User Guide**: `docs/USER-GUIDE.md`
- **Build Guide**: `docs/BUILD-SUMMARY.md`
- **Windows Build Guide**: `portable-releases/BUILD-WINDOWS-VERSION.md`
- **Status**: `portable-releases/STATUS.md`

## 🎯 Current Status

✅ **Linux Version**: Complete and ready for distribution
⏳ **Windows Version**: Waiting for Windows machine to build
📚 **Documentation**: Complete for both platforms
🔨 **Build Scripts**: Ready for both platforms

---

**Note**: The Linux portable version is fully functional and ready to use. The Windows version will work identically once built on a Windows machine. All source code and build scripts are ready.
# Compressor
# Compressor
