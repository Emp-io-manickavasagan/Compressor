# Building Windows Portable Version

The Linux portable version is ready, but the Windows version needs to be built on a Windows machine.

## ✅ What's Ready

- ✅ Source code (in `../src/`)
- ✅ Build script (`../src/build.bat`)
- ✅ Package script (`../src/package-windows.bat`)
- ✅ Installation guide (`INSTALL-WINDOWS.txt`)
- ✅ Documentation (all in `../docs/`)

## ❌ What's Missing

- ❌ Windows executable (Compressor.exe)
- ❌ Windows portable package (Compressor-Windows-Portable/)
- ❌ Windows portable ZIP file

## 🔧 How to Build (When You Have Windows Access)

### Option 1: Using MSYS2 (Recommended - Easiest)

#### Step 1: Install MSYS2
1. Download from: https://www.msys2.org/
2. Run the installer
3. Follow installation wizard

#### Step 2: Install Dependencies
Open "MSYS2 MinGW 64-bit" terminal and run:
```bash
pacman -Syu
pacman -S mingw-w64-x86_64-cmake mingw-w64-x86_64-gcc mingw-w64-x86_64-qt6 mingw-w64-x86_64-zstd
```

#### Step 3: Build
In MSYS2 terminal:
```bash
cd /c/path/to/Compressor_v5.3/src
./build.bat
```

#### Step 4: Create Portable Package
```bash
./package-windows.bat
```

#### Step 5: Result
The portable package will be created at:
`../portable-releases/Compressor-Windows-Portable/`

#### Step 6: Create ZIP for Distribution
In Windows Explorer:
1. Navigate to `portable-releases/`
2. Right-click `Compressor-Windows-Portable` folder
3. Select "Send to" → "Compressed (zipped) folder"
4. Rename to `Compressor-Windows-Portable.zip`

---

### Option 2: Using Visual Studio

#### Step 1: Install Visual Studio
1. Download: https://visualstudio.microsoft.com/downloads/
2. Install "Desktop development with C++" workload

#### Step 2: Install CMake
Download from: https://cmake.org/download/

#### Step 3: Install Qt6
Download from: https://www.qt.io/download-qt-installer

#### Step 4: Install ZSTD via vcpkg
```cmd
git clone https://github.com/Microsoft/vcpkg.git
cd vcpkg
.\bootstrap-vcpkg.bat
.\vcpkg install zstd:x64-windows
```

#### Step 5: Build
Open "Developer Command Prompt for VS" and run:
```cmd
cd C:\path\to\Compressor_v5.3\src
build.bat
```

#### Step 6: Create Portable Package
```cmd
package-windows.bat
```

---

### Option 3: Using Qt Creator (Easiest GUI Method)

#### Step 1: Install Qt Creator
Download from: https://www.qt.io/download-qt-installer
(Includes Qt, CMake, and compiler)

#### Step 2: Open Project
1. Launch Qt Creator
2. File → Open File or Project
3. Select `src/CMakeLists.txt`

#### Step 3: Configure
1. Select "Desktop Qt 6.x.x MinGW 64-bit" kit
2. Click "Configure Project"

#### Step 4: Build
1. Click the hammer icon (Build)
2. Or press Ctrl+B

#### Step 5: Create Portable Package
Open terminal in Qt Creator:
```cmd
cd src
package-windows.bat
```

---

## 📦 Expected Output

After successful build and packaging, you should have:

```
portable-releases/
├── Compressor-Linux-Portable.tar.gz (23 MB) ✅ DONE
├── Compressor-Linux-Portable/ ✅ DONE
└── Compressor-Windows-Portable/ ❌ TO BE CREATED
    ├── Compressor.exe
    ├── Qt6Core.dll
    ├── Qt6Gui.dll
    ├── Qt6Widgets.dll
    ├── libzstd.dll
    ├── libgcc_s_seh-1.dll
    ├── libstdc++-6.dll
    ├── libwinpthread-1.dll
    ├── platforms/
    │   └── qwindows.dll
    └── README.txt
```

Then create ZIP:
```
portable-releases/
└── Compressor-Windows-Portable.zip (~20 MB) ❌ TO BE CREATED
```

---

## 🧪 Testing

After building:

1. Navigate to `portable-releases/Compressor-Windows-Portable/`
2. Double-click `Compressor.exe`
3. Test compression:
   - Click "Compress" tab
   - Browse for a test file
   - Click "Compress"
   - Verify .zst file is created
4. Test decompression:
   - Click "Decompress" tab
   - Browse for the .zst file
   - Click "Decompress"
   - Verify original file is restored

---

## 🐛 Troubleshooting

### "cmake not found"
- Install CMake from https://cmake.org/download/
- Or use MSYS2: `pacman -S mingw-w64-x86_64-cmake`

### "Qt not found"
- Install Qt6 from https://www.qt.io/download-qt-installer
- Or use MSYS2: `pacman -S mingw-w64-x86_64-qt6`

### "ZSTD not found"
- Use MSYS2: `pacman -S mingw-w64-x86_64-zstd`
- Or use vcpkg: `vcpkg install zstd:x64-windows`

### "VCRUNTIME140.dll missing" (when testing)
- Install Visual C++ Redistributable:
  https://aka.ms/vs/17/release/vc_redist.x64.exe

### Missing DLLs in portable package
- Re-run `package-windows.bat`
- Manually copy missing DLLs from Qt installation

---

## 📋 Checklist

Before building:
- [ ] Windows 10 or 11 (64-bit)
- [ ] CMake installed
- [ ] Qt6 installed
- [ ] ZSTD library installed
- [ ] C++ compiler (MinGW or MSVC)

Building:
- [ ] Run `build.bat` successfully
- [ ] Executable created in `../build/`
- [ ] Run `package-windows.bat`
- [ ] Portable folder created

Testing:
- [ ] Compressor.exe runs without errors
- [ ] Can compress a file
- [ ] Can decompress a file
- [ ] All DLLs are present

Distribution:
- [ ] Create ZIP file
- [ ] Test ZIP on clean Windows installation
- [ ] Upload to distribution platform

---

## 📤 After Building

Once you have the Windows portable package:

1. **Create ZIP**:
   - Right-click `Compressor-Windows-Portable` folder
   - "Send to" → "Compressed (zipped) folder"

2. **Test on Clean System** (if possible):
   - Extract ZIP on another Windows PC
   - Run Compressor.exe
   - Test compression/decompression

3. **Upload for Distribution**:
   - Upload `Compressor-Windows-Portable.zip` to:
     - GitHub Releases
     - Your website
     - Google Drive / Dropbox
     - File hosting service

4. **Update Documentation**:
   - Update main README.md to show Windows version is available
   - Add download link

---

## 🔗 Resources

- MSYS2: https://www.msys2.org/
- Qt: https://www.qt.io/download-qt-installer
- CMake: https://cmake.org/download/
- Visual Studio: https://visualstudio.microsoft.com/downloads/
- ZSTD: https://github.com/facebook/zstd

---

## 💡 Alternative: Build on Linux for Windows (Cross-Compilation)

If you want to build Windows version from Linux (advanced):

```bash
# Install MinGW cross-compiler
sudo apt install mingw-w64 cmake

# Install Qt for MinGW (more complex)
# This requires Qt built for MinGW cross-compilation

# Build
mkdir build-windows
cd build-windows
cmake -DCMAKE_TOOLCHAIN_FILE=../mingw-toolchain.cmake ../src
make
```

Note: Cross-compilation is complex and not recommended for beginners.
It's easier to build on actual Windows.

---

## 📞 Need Help?

If you encounter issues:
1. Check `../docs/BUILD-SUMMARY.md`
2. Check `../docs/install-deps-windows.txt`
3. Ensure all dependencies are installed
4. Try Qt Creator method (easiest)

---

**Status**: ⏳ Waiting for Windows build
**Linux Version**: ✅ Complete and ready
**Windows Version**: ❌ Needs to be built on Windows machine
