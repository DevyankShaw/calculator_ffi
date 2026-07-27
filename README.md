# Flutter + C (FFI) Calculator — Learning Project

A step-by-step, zero-abstraction educational project designed to master the internals of **Dart FFI** and native C interoperability from scratch.

---

## 🎯 Goal & Philosophy
- Learn how Dart FFI works under the hood without relying on code generators (`ffigen`), wrappers, CMake, or automated build hooks.
- Handwritten C code, explicit `clang` build scripts, manual `dart:ffi` bindings, and clean architecture.
- Modular layout designed for easy migration to the official Dart FFI package structure in later phases.

---

## 🗺️ Learning Roadmap

- [x] **Phase 1: Simple Exported Functions** — `add`, `multiply`, `factorial`, `Int32`, `NativeFunction`, symbol lookup.
- [x] **Phase 2: String Handling** — `Pointer<Utf8>`, memory allocation, `malloc`, `free`, `toNativeUtf8()`, `toDartString()`.
- [ ] **Phase 3: Memory Allocation & Ownership** — `calloc`, `malloc`, `free`, lifetime management.
- [ ] **Phase 4: Arrays & Memory Safety** — Pass/return arrays (`Pointer<Int32>`, `Pointer<Double>`).
- [ ] **Phase 5: Structs** — `Struct`, `@Int32()`, nested structures, external fields.
- [ ] **Phase 6: Callbacks** — Passing Flutter/Dart functions to C as native function pointers.
- [ ] **Phase 7: Performance Benchmarks** — Pure Dart vs Native C computation comparison.
- [ ] **Phase 8: Defensive Error Handling** — Return codes, NULL pointers, defensive programming.
- [ ] **Phase 9: Modular C Architecture** — Splitting C implementation into multiple modules/headers.
- [ ] **Phase 10: Official Package Migration** — Reorganizing to resemble standard Dart FFI package layout.

---

## 🚀 Quick Start (Phase 1 & Phase 2)

### 1. Prerequisites
- Clang compiler (`clang --version`)
- Dart SDK 3.0+ / Flutter 3.0+

### 2. Build the Native Library
```bash
# From project root:
bash native/scripts/build_native.sh
```
This compiles `native/src/calculator.c` and `native/src/strings.c` using `clang` and outputs `libcalculator.dylib` (macOS), `libcalculator.so` (Linux), or `calculator.dll` (Windows) under `native/build/<platform>/`.

### 3. Run Unit Tests
```bash
cd flutter_app
dart test
```

### 4. Run Console Demo
```bash
cd flutter_app
dart run lib/main.dart
```

---

## 📂 Project Structure

```
calculator_ffi/
├── flutter_app/
│   ├── lib/
│   │   ├── main.dart                          ← Console demo (Phase 1 & Phase 2)
│   │   ├── ffi/
│   │   │   ├── dynamic_library_loader.dart    ← Platform detection & DynamicLibrary.open
│   │   │   └── bindings/
│   │   │       ├── calculator_bindings.dart   ← Arithmetic FFI bindings
│   │   │       └── string_bindings.dart       ← String FFI bindings
│   │   └── services/
│   │       ├── calculator_service.dart        ← High-level arithmetic Dart API
│   │       └── string_service.dart            ← High-level string Dart API (memory safe)
│   ├── test/
│   │   ├── calculator_ffi_test.dart           ← Arithmetic unit tests
│   │   └── string_ffi_test.dart               ← String unit tests
│   └── pubspec.yaml
│
├── native/
│   ├── include/
│   │   ├── calculator.h                       ← C arithmetic header & EXPORT macro
│   │   └── strings.h                          ← C string header
│   ├── src/
│   │   ├── calculator.c                       ← Primitive arithmetic functions
│   │   └── strings.c                          ← String manipulation & memory functions
│   ├── build/
│   │   └── macos/                             ← Generated shared dynamic library
│   ├── scripts/
│   │   ├── build_native.sh                    ← Clang build script (macOS/Linux)
│   │   └── build_native.bat                   ← Clang build script (Windows)
│   └── README.md
│
├── docs/
│   ├── phase_01.md                            ← Deep dive guide & challenge
│   ├── phase_02.md                            ← String encodings, heap rules & challenge
│   └── ffi_notes.md                           ← Running FFI terms glossary
│
└── README.md
```
