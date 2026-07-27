# Changelog

All notable changes to this project will be documented in this file.

## [1.1.0] - Phase 2: String Handling & Memory Management

### Added
- **Native Strings C Module**: `strings.h` and `strings.c` implementing `print_message`, `get_version`, `reverse_string`, `free_string`, `to_uppercase`, and `count_vowels`.
- **String FFI Bindings**: `string_bindings.dart` binding native C `const char*` / `char*` functions to `Pointer<Utf8>`.
- **High-Level Service**: `string_service.dart` providing memory-safe string marshalling using `toNativeUtf8()`, `toDartString()`, and `try...finally` cleanup blocks for all string functions.
- **Unit Tests**: `string_ffi_test.dart` testing string passing, returning static strings, dynamic reversal, uppercase conversion, vowel counting, and null handling (35/35 passing tests).
- **Documentation**: Comprehensive learning guide `docs/phase_02.md` explaining string encoding, heap allocation, ownership rules, and memory leak prevention.

### Refactored
- **Project Name**: Renamed project branding and references from `calculator_ffi` to `dart_ffi_internals` to reflect the expanded scope beyond basic arithmetic (including C strings, memory management, arrays, and callbacks).

## [1.0.0] - Phase 1: Simple Exported Functions

### Added
- **Native C Library**: `calculator.h` and `calculator.c` declaring and implementing primitive exported functions (`add`, `multiply`, `factorial`, `subtract`, `power`).
- **Clang Build System**: `build_native.sh` (macOS/Linux) and `build_native.bat` (Windows) for compiling C code into shared dynamic libraries (`.dylib`, `.so`, `.dll`).
- **Dart FFI Layer**:
  - `DynamicLibraryLoader`: Platform detection and directory search for `native/build` up parent directory tree.
  - `CalculatorBindings`: Handwritten FFI bindings mapping native `Int32` functions (`add`, `multiply`, `factorial`, `subtract`, `power`) to Dart signatures using `lookupFunction()`.
  - `CalculatorService`: Clean Dart service API hiding low-level FFI details.
- **Console App & Demo**: `main.dart` entrypoint demonstrating native execution of all 5 C functions (`add`, `multiply`, `factorial`, `subtract`, `power`).
- **Tests**: Comprehensive unit test suite in `calculator_ffi_test.dart` verifying arithmetic operations, powers, factorials, and error handling.
- **Documentation**: Comprehensive learning guide `docs/phase_01.md` (with hands-on challenge) and running glossary `docs/ffi_notes.md`.

### Refactored
- Streamlined `CalculatorBindings` symbol lookup by using `library.lookupFunction<NativeAdd, DartAdd>('add')`.
- Improved dynamic library path resolution to search parent directories dynamically.
