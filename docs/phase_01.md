# Phase 1: Simple Exported Functions & Primitives

Welcome to Phase 1 of your **Flutter + C (FFI)** deep-dive! In this phase, we start with the absolute fundamentals: exporting simple arithmetic functions from C and invoking them from Dart via `dart:ffi`.

---

## 1. Theory & Core Concepts

### 1.1 What is FFI?
**Foreign Function Interface (FFI)** is a mechanism by which a program written in one programming language can call functions or use services written in another programming language (typically C or C++).

In Dart, `dart:ffi` provides native interoperability with C ABIs (Application Binary Interfaces).

### 1.2 Why can't Dart / Flutter execute C code directly?
Dart runs inside the **Dart Virtual Machine (VM)**. The VM manages its own heap memory, object representation, garbage collector, and execution thread pool.

Native C code, on the other hand:
- Compiles directly to machine code (x86_64, arm64).
- Operates on primitive C stack frames or unmanaged heap allocations.
- Has no knowledge of Dart object references, garbage collection, or Dart VM execution context.

Because the Dart VM and C operate in fundamentally different runtime environments, we need a bridge to translate call conventions, parameters, and primitive types across the language boundary. That bridge is `dart:ffi`.

---

## 2. How C Solves It: Dynamic Libraries & Symbol Tables

When C code is compiled into a shared dynamic library (`.dylib` on macOS, `.so` on Linux, `.dll` on Windows), the compiler produces machine code instructions and exposes a **Symbol Table**.

The symbol table is a dynamic dictionary mapping function names (symbols) to memory addresses within the loaded library.

```c
// Native C header (calculator.h)
#ifndef CALCULATOR_H
#define CALCULATOR_H

#ifdef _WIN32
  #define EXPORT __declspec(dllexport)
#else
  #define EXPORT __attribute__((visibility("default")))
#endif

#ifdef __cplusplus
extern "C" {
#endif

EXPORT int add(int a, int b);
EXPORT int multiply(int a, int b);
EXPORT int factorial(int n);

#ifdef __cplusplus
}
#endif

#endif
```

### Why `extern "C"`?
In C++, function names undergo **name mangling** (e.g., `add` might become `_Z3addii`) to support function overloading. `extern "C"` forces the compiler to produce a standard C ABI symbol table without mangling, producing a clean `_add` symbol.

### Why `visibility("default")` / `__declspec(dllexport)`?
By default, when building shared libraries with flags like `-fvisibility=hidden`, symbols are hidden to reduce binary size and avoid conflicts. Specifying explicit export attributes explicitly publishes `_add`, `_multiply`, and `_factorial` into the public symbol table.

---

## 3. How `dart:ffi` Bridges the Two

The FFI lookup process consists of 4 distinct steps:

```
┌─────────────────────────────────────────────────────────┐
│                      Dart VM Realm                      │
│                                                         │
│   1. DynamicLibrary.open('libcalculator.dylib')         │
│                        │                                │
│                        ▼                                │
│   2. library.lookup<NativeFunction<NativeAdd>>('add')   │
│                        │                                │
│                        ▼                                │
│   3. pointer.asFunction<DartAdd>()                      │
│                        │                                │
│                        ▼                                │
│   4. add(15, 27)  ───► Marshalling                      │
└────────────────────────┬────────────────────────────────┘
                         │ CPU Register / Stack Pass
┌────────────────────────▼────────────────────────────────┐
│                    Native OS C Realm                    │
│                                                         │
│   Execution Address: 0x000000010034a328                 │
│   C Code: int add(int a, int b) { return a + b; }      │
└─────────────────────────────────────────────────────────┘
```

### 3.1 Memory Flow Diagram

```
Dart Code (High Level)
  │
  ├─► Calls service.add(15, 27)
  │
Dart FFI Marshaller
  │
  ├─► Converts Dart 64-bit int '15' ──► C 32-bit int (Register w0 / edi)
  ├─► Converts Dart 64-bit int '27' ──► C 32-bit int (Register w1 / esi)
  │
CPU Stack / Registers
  │
  ├─► Jumps to native memory address (Symbol: _add)
  │
Native C Execution Frame
  │
  ├─► Executes machine instruction: add w0, w0, w1
  ├─► Returns result (42) in register w0
  │
Dart FFI Unmarshaller
  │
  └─► Converts 32-bit result (42) back to Dart 64-bit int
```

---

## 4. Understanding Type Mapping & Two Typedefs

In Dart FFI, every native function binding requires **two typedefs**:

```c
// C Declaration:
int add(int a, int b);
```

```dart
// Dart FFI Binding:
typedef NativeAdd = Int32 Function(Int32 a, Int32 b);
typedef DartAdd   = int Function(int a, int b);
```

### Why two typedefs?

1. **`NativeAdd` (`Int32 Function(Int32, Int32)`)**:
   - Uses native FFI types (`Int32`, `Double`, `Pointer`, etc.) from `dart:ffi`.
   - Tells the Dart VM **exact C memory layout & ABI rules**: "Pass two 32-bit signed integers in registers/stack according to platform calling conventions, and expect a 32-bit signed integer return."

2. **`DartAdd` (`int Function(int, int)`)**:
   - Uses standard Dart types (`int`, `double`).
   - Describes how the generated Dart function object will be invoked from idiomatic Dart code.

### Linking Typedefs to Native Symbols

There are two equivalent ways to look up and bind native symbols in `dart:ffi`:

#### Method 1: Two-step lookup & cast (`lookup` + `asFunction`)
```dart
final Pointer<NativeFunction<NativeAdd>> pointer = library.lookup('add');
final DartAdd add = pointer.asFunction<DartAdd>();
```
- `lookup<NativeFunction<NativeAdd>>('add')` resolves the raw memory address of symbol `_add` from the library's symbol table.
- `asFunction<DartAdd>()` generates a trampoline function handling register/stack parameter marshalling between Dart and C.

#### Method 2: One-step convenience method (`lookupFunction`) — Recommended
```dart
final DartAdd add = library.lookupFunction<NativeAdd, DartAdd>('add');
```
`lookupFunction<NativeSignature, DartSignature>('symbol_name')` combines `lookup` and `asFunction` into a single, cleaner call. This is the preferred syntax used in `calculator_bindings.dart`.

---

## 5. Implementation Walkthrough

### 5.1 Native Library (`native/src/calculator.c`)
[calculator.c](../native/src/calculator.c) implements three primitive operations:
- `add`: Sum of two integers
- `multiply`: Product of two integers
- `factorial`: Iterative factorial calculation (returns -1 for negative numbers)

### 5.2 Build Script (`native/scripts/build_native.sh`)
Compiles the C file into a shared dynamic library using `clang`:
```bash
clang -shared -fPIC -fvisibility=hidden -I../include -o ../build/macos/libcalculator.dylib ../src/calculator.c
```

### 5.3 Dynamic Library Loader (`flutter_app/lib/ffi/dynamic_library_loader.dart`)
[dynamic_library_loader.dart](../flutter_app/lib/ffi/dynamic_library_loader.dart) inspects `Platform.operatingSystem` to locate and load the correct library file (`.dylib`, `.so`, or `.dll`).

### 5.4 Low-level Bindings (`flutter_app/lib/ffi/bindings/calculator_bindings.dart`)
[calculator_bindings.dart](../flutter_app/lib/ffi/bindings/calculator_bindings.dart) binds native C function pointers to Dart functions.

### 5.5 Calculator Service (`flutter_app/lib/services/calculator_service.dart`)
[calculator_service.dart](../flutter_app/lib/services/calculator_service.dart) provides a clean, decoupled Dart interface.

---

## 6. Unit Testing

Tests in [calculator_ffi_test.dart](../flutter_app/test/calculator_ffi_test.dart) verify behavior across normal, zero, negative, and error cases:

```bash
# Build native library first
cd native/scripts && bash build_native.sh

# Run unit tests
cd ../../flutter_app && dart test
```

---

## 7. Common Mistakes & Debugging Tips

| Mistake | Symptom | Solution |
|---------|---------|----------|
| **Symbol Not Found** (`ArgumentError: Failed to lookup symbol`) | `DynamicLibrary.lookup` throws at runtime | Verify export macro (`EXPORT` / `__attribute__((visibility("default")))`) and check exported symbols using `nm -gU libcalculator.dylib`. |
| **Type Mismatch** (e.g. using `Int64` for C `int`) | Garbage values or integer overflow | On 64-bit systems, C `int` is usually 32-bit (`Int32`), whereas Dart `int` is 64-bit. Always match C primitive sizes carefully (`int` -> `Int32`, `long long` / `int64_t` -> `Int64`). |
| **Library Not Found** | `ArgumentError: Cannot open dynamic library` | Ensure build script ran prior to executing Dart code and path resolution handles working directory variations correctly. |
| **Missing `-fPIC` or `-shared`** | Clang compilation fails or produces static object | Always include `-shared` (and `-fPIC` on Linux) when targeting dynamic libraries. |

---

## 8. 🏋️ Hands-on Challenge for You!

Before moving on to Phase 2 (String Handling & Memory Management), complete this small exercise to consolidate your understanding:

### Task: Add `subtract` and `power` functions

1. Open [`native/include/calculator.h`](../native/include/calculator.h) and declare:
   - `EXPORT int subtract(int a, int b);`
   - `EXPORT int power(int base, int exp);` (return 1 for `exp == 0`, return -1 for negative exponent).
2. Open [`native/src/calculator.c`](../native/src/calculator.c) and write the implementations.
3. Re-run `bash native/scripts/build_native.sh`.
4. Add corresponding `NativeSubtract`/`DartSubtract` and `NativePower`/`DartPower` typedefs & bindings in [`calculator_bindings.dart`](../flutter_app/lib/ffi/bindings/calculator_bindings.dart).
5. Expose `subtract` and `power` in [`calculator_service.dart`](../flutter_app/lib/services/calculator_service.dart).
6. Add unit tests in [`test/calculator_ffi_test.dart`](../flutter_app/test/calculator_ffi_test.dart) and make sure `dart test` passes!
