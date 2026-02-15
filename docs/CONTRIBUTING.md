# Contributing to ZSTD Compressor

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- Your operating system and version
- Qt version (if known)
- Steps to reproduce the bug
- Expected behavior
- Actual behavior
- Error messages or screenshots

### Suggesting Features

Feature suggestions are welcome! Please create an issue describing:
- The feature you'd like to see
- Why it would be useful
- How it should work
- Any implementation ideas

### Code Contributions

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Test thoroughly on your platform
5. Commit with clear messages: `git commit -m "Add feature X"`
6. Push to your fork: `git push origin feature-name`
7. Create a Pull Request

## Development Setup

### Linux
```bash
./install-deps-linux.sh
./build.sh
```

### Windows
See `install-deps-windows.txt` for setup instructions.

## Code Style

### C++ Guidelines
- Use C++17 features
- Follow Qt naming conventions
- Use meaningful variable names
- Add comments for complex logic
- Keep functions focused and small

### Example
```cpp
// Good
void CompressionWorker::compressFile(const QString& inputPath) {
    // Implementation
}

// Avoid
void CompressionWorker::cf(const QString& ip) {
    // Implementation
}
```

## Testing

Before submitting:
1. Build successfully: `./build.sh` or `build.bat`
2. Test compression with various file types
3. Test decompression
4. Check for memory leaks (if possible)
5. Test on your target platform

## Documentation

When adding features:
- Update README.md if user-facing
- Update USER-GUIDE.md for end-user features
- Add comments in code
- Update CHANGELOG.md

## Pull Request Process

1. Ensure your code builds without warnings
2. Update documentation as needed
3. Add yourself to contributors if you'd like
4. Describe your changes clearly in the PR
5. Link any related issues

## Areas for Contribution

### Easy
- Documentation improvements
- UI text improvements
- Bug fixes
- Testing on different platforms

### Medium
- Add progress bar
- Add cancel button
- Improve error handling
- Add file drag-and-drop

### Advanced
- Batch compression
- Compression level selector
- Archive creation (TAR + ZSTD)
- Command-line interface
- Compression preview

## Questions?

Feel free to create an issue for any questions about contributing!

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
