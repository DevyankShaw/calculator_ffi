# Native C Library — Calculator

This folder contains the native C source code, headers, and build scripts for the dynamic calculator library.

---

## Structure
- `include/calculator.h`: Public header file declaring exported C functions.
- `src/calculator.c`: Implementation file.
- `scripts/build_native.sh`: Shell build script using `clang` directly for macOS and Linux.
- `scripts/build_native.bat`: Batch build script using `clang` directly for Windows.
- `build/`: Target directory where compiled shared dynamic libraries are written:
  - `build/macos/libcalculator.dylib`
  - `build/linux/libcalculator.so`
  - `build/windows/calculator.dll`

---

## Compiling Manually

### macOS:
```bash
clang -shared -fPIC -fvisibility=hidden -Iinclude -o build/macos/libcalculator.dylib src/calculator.c
```

### Linux:
```bash
clang -shared -fPIC -fvisibility=hidden -Iinclude -o build/linux/libcalculator.so src/calculator.c
```

### Windows:
```cmd
clang -shared -fvisibility=hidden -Iinclude -o build\windows\calculator.dll src\calculator.c
```
