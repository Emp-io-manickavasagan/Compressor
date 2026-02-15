# Source Code Folder

This folder contains all C++ source code and build scripts.

## 📁 Contents

### Source Files
- **compressor.h** - Header file with class definitions
- **compressor.cpp** - Main implementation (~500 lines)
- **main.cpp** - Application entry point
- **CMakeLists.txt** - Cross-platform build configuration

### Build Scripts
- **build.sh** - Linux build script
- **build.bat** - Windows build script
- **install-deps-linux.sh** - Auto-install Linux dependencies

### Packaging Scripts
- **package-linux.sh** - Create Linux portable package
- **package-windows.bat** - Create Windows portable package

## 🔨 Building

### Linux

1. Install dependencies:
```bash
./install-deps-linux.sh
```

2. Build:
```bash
./build.sh
```

3. Create portable package:
```bash
./package-linux.sh
```

The portable package will be created in `../portable-releases/`

### Windows

1. Install dependencies (see `../docs/install-deps-windows.txt`)

2. Build:
```bash
build.bat
```

3. Create portable package:
```bash
package-windows.bat
```

## 📊 Code Structure

### Classes

**CompressionWorker** (QObject)
- Handles compression/decompression in separate thread
- Emits progress signals
- Methods: `process()`

**CompressionGUI** (QMainWindow)
- Main application window
- Two-tab interface (Compress/Decompress)
- Methods: `setupCompressTab()`, `setupDecompressTab()`, `startCompress()`, `startDecompress()`

### Key Features

- Multi-threaded compression using QThread
- ZSTD level 19 compression
- Real-time progress logging
- File browser integration
- Auto-naming of output files

## 🧪 Testing

After building:
```bash
cd ../build
./Compressor
```

## 📚 Documentation

For complete documentation, see `../docs/`:
- Build guide: `../docs/BUILD-SUMMARY.md`
- Project structure: `../docs/PROJECT-STRUCTURE.md`
- Contributing: `../docs/CONTRIBUTING.md`

## 🔧 Development

### Modify Code
1. Edit source files (compressor.cpp, compressor.h, main.cpp)
2. Rebuild: `./build.sh` or `build.bat`
3. Test: `../build/Compressor`
4. Package: `./package-linux.sh` or `package-windows.bat`

### Clean Build
```bash
rm -rf ../build
./build.sh
```

## 📦 Output

Build output goes to `../build/`:
- Executable: `../build/Compressor`
- Object files and CMake files

Portable packages go to `../portable-releases/`:
- Linux: `Compressor-Linux-Portable.tar.gz`
- Windows: `Compressor-Windows-Portable/`

## 🎯 Requirements

### Linux
- CMake 3.16+
- Qt6 or Qt5 (Core, Widgets)
- libzstd-dev
- GCC or Clang with C++17 support

### Windows
- CMake 3.16+
- Qt6 or Qt5
- ZSTD library
- MinGW or MSVC compiler

## 📄 License

MIT License - See `../docs/LICENSE`
