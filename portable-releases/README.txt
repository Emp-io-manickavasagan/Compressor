================================================================================
PORTABLE RELEASES FOLDER
================================================================================

This folder contains the ready-to-distribute portable applications.

CONTENTS:
---------

Linux:
  • Compressor-Linux-Portable/           - Extracted portable app
  • Compressor-Linux-Portable.tar.gz     - Compressed archive (23 MB)
    → DISTRIBUTE THIS FILE to Linux users

Windows (after building):
  • Compressor-Windows-Portable/         - Portable app folder
    → ZIP THIS FOLDER and distribute to Windows users

================================================================================
FOR END USERS
================================================================================

LINUX USERS:
------------
1. Download: Compressor-Linux-Portable.tar.gz
2. Extract: tar -xzf Compressor-Linux-Portable.tar.gz
3. Run: cd Compressor-Linux-Portable && ./Compressor.sh

WINDOWS USERS:
--------------
1. Download: Compressor-Windows-Portable.zip
2. Extract the ZIP file
3. Double-click: Compressor.exe

================================================================================
DISTRIBUTION
================================================================================

Upload these files to:
  • GitHub Releases (recommended)
  • Your website
  • Google Drive / Dropbox
  • File hosting services

Include:
  • The portable archive (tar.gz or zip)
  • USER-GUIDE.md (from parent folder)
  • System requirements

================================================================================
SYSTEM REQUIREMENTS
================================================================================

Linux:
  • Ubuntu 20.04+, Fedora 32+, Debian 11+, or similar
  • glibc 2.31+
  • X11 or Wayland display server
  • ~50 MB disk space

Windows:
  • Windows 10 or 11 (64-bit)
  • Visual C++ Redistributable (usually pre-installed)
  • ~30 MB disk space

================================================================================
REBUILDING
================================================================================

To rebuild the portable packages:

Linux:
  $ cd ..
  $ ./build.sh
  $ ./package-linux.sh

Windows:
  > cd ..
  > build.bat
  > package-windows.bat

The new packages will be placed in this folder.

================================================================================
