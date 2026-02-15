@echo off
REM Portable build script for Windows

echo ==========================================
echo Building Portable Compressor for Windows
echo ==========================================

REM Check for CMake
where cmake >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Error: cmake not found. Please install CMake from https://cmake.org/download/
    exit /b 1
)

REM Clean and create build directory
if exist build rmdir /s /q build
mkdir build
cd build

REM Configure with MinGW or MSVC
echo.
echo Configuring build...
cmake -DCMAKE_BUILD_TYPE=Release -G "MinGW Makefiles" ..
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo MinGW not found, trying MSVC...
    cmake -DCMAKE_BUILD_TYPE=Release ..
    if %ERRORLEVEL% NEQ 0 (
        echo Error: Build configuration failed
        exit /b 1
    )
)

REM Build
echo.
echo Building...
cmake --build . --config Release

echo.
echo ==========================================
echo Build Complete!
echo ==========================================
echo Executable: build\Release\Compressor.exe or build\Compressor.exe
echo.
echo To create portable package:
echo   package-windows.bat
echo.

cd ..
