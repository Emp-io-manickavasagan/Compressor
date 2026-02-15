# ZSTD Compressor - User Guide

Simple, powerful file compression tool with maximum compression ratio.

## Quick Start

### Compress a File
1. Open the application
2. Click "Compress" tab
3. Click "Browse Input" and select your file
4. Output file is auto-named (adds .zst extension)
5. Click "Compress" button
6. Wait for completion (see progress in log)

### Decompress a File
1. Click "Decompress" tab
2. Click "Browse Input" and select .zst file
3. Output file is auto-named (adds _decompressed)
4. Click "Decompress" button
5. Wait for completion

## Features

### High Compression
- Uses ZSTD level 19 (maximum compression)
- Typical results: 10-30% of original size
- Better than ZIP, similar to 7z/xz

### Fast Processing
- Multi-threaded (uses all CPU cores)
- Speed: 50-200 MB/s depending on your CPU
- Faster than most other high-compression formats

### Real-time Progress
- See compression statistics live
- Original size, compressed size, ratio
- Processing speed in MB/s
- Time elapsed

## Understanding the Output

### Compression Log Example
```
Original size: 100,000,000 bytes (95.37 MB)
Compression level: 19 (High)
Threads: ALL CPU cores

==================================================
COMPRESSION COMPLETE
==================================================
Compressed size: 15,234,567 bytes (14.53 MB)
Compression ratio: 15.23%
Time: 2.45 seconds
Speed: 38.93 MB/s
```

This means:
- Original: 95.37 MB
- Compressed: 14.53 MB (saved 80.84 MB!)
- Ratio: 15.23% (smaller is better)
- Took 2.45 seconds

### Decompression Log Example
```
==================================================
DECOMPRESSION COMPLETE
==================================================
Compressed size: 15,234,567 bytes
Decompressed size: 100,000,000 bytes
Time: 0.85 seconds
Speed: 112.36 MB/s
```

Decompression is typically 3-5x faster than compression.

## Best Practices

### What to Compress
✅ Good candidates:
- Text files (CSV, JSON, XML, logs)
- Source code
- Documents (not already compressed)
- Database dumps
- Large datasets

❌ Already compressed (won't help much):
- Images (JPG, PNG)
- Videos (MP4, MKV)
- Audio (MP3, AAC)
- Archives (ZIP, RAR, 7z)

### File Naming
- Compressed files get .zst extension
- Keep original files until you verify compression worked
- Decompressed files get _decompressed suffix by default

### Performance Tips
- Larger files = better compression ratio
- More CPU cores = faster processing
- SSD storage = faster read/write
- Close other heavy applications during compression

## Troubleshooting

### "Cannot open input file"
- Check file exists and you have read permission
- File might be in use by another program
- Try closing other applications

### "Cannot write output file"
- Check you have write permission in output folder
- Ensure enough disk space available
- Output folder must exist

### Slow compression
- Normal for large files (100+ MB)
- Level 19 is slow but gives best compression
- Check CPU usage (should be near 100%)
- Ensure file is on fast storage (SSD)

### Application won't start (Linux)
```bash
chmod +x Compressor.sh
./Compressor.sh
```

### Application won't start (Windows)
- Install Visual C++ Redistributable
- Check Windows version (needs Windows 10+)
- Run as Administrator if permission issues

## Keyboard Shortcuts

- Tab: Switch between Compress/Decompress tabs
- Ctrl+O: Browse input file (when input field focused)
- Enter: Start compression/decompression (when button focused)

## Technical Details

### Compression Algorithm
- ZSTD (Zstandard) by Facebook/Meta
- Level 19 (maximum, range is 1-22)
- Multi-threaded compression
- Dictionary-based compression

### File Format
- Standard .zst format
- Compatible with command-line zstd tool
- Can decompress with: `zstd -d file.zst`
- Can compress with: `zstd -19 file`

### System Requirements
- Linux: glibc 2.31+ (Ubuntu 20.04+)
- Windows: Windows 10/11 64-bit
- RAM: 100-500 MB during compression
- CPU: More cores = faster compression

## Command Line Alternative

If you prefer command line:

### Linux/Mac
```bash
# Compress
zstd -19 -T0 input_file -o output.zst

# Decompress
zstd -d input.zst -o output_file
```

### Windows (with zstd installed)
```cmd
REM Compress
zstd -19 -T0 input_file -o output.zst

REM Decompress
zstd -d input.zst -o output_file
```

## FAQ

**Q: Is this safe? Will it damage my files?**
A: Yes, it's safe. ZSTD is a proven algorithm used by Facebook, Linux kernel, and many others. Always keep originals until you verify.

**Q: Can I compress multiple files?**
A: Currently one file at a time. For multiple files, create a TAR archive first, then compress it.

**Q: How does this compare to ZIP?**
A: Much better compression (30-50% smaller) but slower. ZIP is faster but larger.

**Q: Can I open .zst files with other tools?**
A: Yes! Use 7-Zip, PeaZip, or command-line zstd tool.

**Q: Is there a file size limit?**
A: No hard limit. Tested with files up to 100+ GB. RAM usage is minimal.

**Q: Can I cancel during compression?**
A: Currently no cancel button. Close the application if needed (safe, just wastes time).

## Support

For issues, questions, or suggestions:
- Check this guide first
- Check DISTRIBUTION.md for technical details
- Report bugs with: OS version, file size, error message

## Version

Version: 1.0
Last updated: 2024
