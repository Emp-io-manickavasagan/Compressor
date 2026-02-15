@echo off
REM Create portable Windows package with all dependencies

echo ==========================================
echo Creating Portable Windows Package
echo ==========================================

REM Find the executable
set EXE_PATH=
if exist "build\Release\Compressor.exe" set EXE_PATH=build\Release\Compressor.exe
if exist "build\Compressor.exe" set EXE_PATH=build\Compressor.exe

if "%EXE_PATH%"=="" (
    echo Error: Compressor.exe not found. Run build.bat first
    exit /b 1
)

REM Create portable releases directory
if not exist "portable-releases" mkdir "portable-releases"

REM Create package directory
set PACKAGE_DIR=portable-releases\Compressor-Windows-Portable
if exist "%PACKAGE_DIR%" rmdir /s /q "%PACKAGE_DIR%"
mkdir "%PACKAGE_DIR%"

REM Copy executable
copy "%EXE_PATH%" "%PACKAGE_DIR%\"

REM Try to find and copy Qt DLLs
echo Copying Qt libraries...

REM Try to find Qt installation
set QT_DIR=
for /f "delims=" %%i in ('where /r C:\ Qt6Core.dll 2^>nul') do set QT_DIR=%%~dpi& goto :found_qt
for /f "delims=" %%i in ('where /r C:\ Qt5Core.dll 2^>nul') do set QT_DIR=%%~dpi& goto :found_qt

:found_qt
if "%QT_DIR%"=="" (
    echo Warning: Qt installation not found automatically.
    echo Please manually copy Qt DLLs to %PACKAGE_DIR%
    echo Required DLLs: Qt6Core.dll, Qt6Gui.dll, Qt6Widgets.dll
    echo Or: Qt5Core.dll, Qt5Gui.dll, Qt5Widgets.dll
    goto :skip_qt
)

echo Found Qt in: %QT_DIR%
copy "%QT_DIR%\Qt*.dll" "%PACKAGE_DIR%\" 2>nul

REM Copy Qt platform plugin
if exist "%QT_DIR%..\plugins\platforms" (
    mkdir "%PACKAGE_DIR%\platforms"
    copy "%QT_DIR%..\plugins\platforms\qwindows.dll" "%PACKAGE_DIR%\platforms\" 2>nul
)

:skip_qt

REM Copy MinGW runtime if present
copy "C:\msys64\mingw64\bin\libgcc_s_seh-1.dll" "%PACKAGE_DIR%\" 2>nul
copy "C:\msys64\mingw64\bin\libstdc++-6.dll" "%PACKAGE_DIR%\" 2>nul
copy "C:\msys64\mingw64\bin\libwinpthread-1.dll" "%PACKAGE_DIR%\" 2>nul
copy "C:\msys64\mingw64\bin\libzstd.dll" "%PACKAGE_DIR%\" 2>nul

REM Create README
echo ZSTD Compressor - Portable Windows Version > "%PACKAGE_DIR%\README.txt"
echo. >> "%PACKAGE_DIR%\README.txt"
echo To run: Double-click Compressor.exe >> "%PACKAGE_DIR%\README.txt"
echo. >> "%PACKAGE_DIR%\README.txt"
echo This package should work on Windows 10/11 without installation. >> "%PACKAGE_DIR%\README.txt"
echo. >> "%PACKAGE_DIR%\README.txt"
echo If you get missing DLL errors, you may need to install: >> "%PACKAGE_DIR%\README.txt"
echo - Visual C++ Redistributable >> "%PACKAGE_DIR%\README.txt"
echo   https://aka.ms/vs/17/release/vc_redist.x64.exe >> "%PACKAGE_DIR%\README.txt"

echo.
echo ==========================================
echo Package Created Successfully!
echo ==========================================
echo Directory: %PACKAGE_DIR%\
echo.
echo To test: cd %PACKAGE_DIR% ^&^& Compressor.exe
echo.
echo To create ZIP archive:
echo   Right-click portable-releases\Compressor-Windows-Portable
echo   Select "Send to" -^> "Compressed (zipped) folder"
echo   Or use 7-Zip
echo.
