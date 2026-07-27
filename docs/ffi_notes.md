# FFI Terms & Concepts Glossary

This document maintains a cumulative list of key concepts and terms encountered throughout the learning roadmap.

---

### `dart:ffi`
The core Dart standard library providing low-level interop primitives for calling C ABIs directly from Dart code.

### `package:ffi`
A helper package providing high-level memory allocation tools (`malloc`, `calloc`), memory arena management (`using`), and String encoders (`Utf8`, `Utf16`).

### Dynamic Library (`.dylib`, `.so`, `.dll`)
A shared library compiled machine-code binary loaded into a process's virtual memory address space at runtime.
- macOS: `.dylib`
- Linux: `.so`
- Windows: `.dll`

### Symbol Table
A dictionary embedded within a compiled library binary mapping exported string names (e.g., `_add`) to their virtual memory addresses.

### `DynamicLibrary.open(path)`
A Dart FFI call that uses operating system dynamic linking primitives (`dlopen` on POSIX, `LoadLibrary` on Windows) to map a dynamic library file into the current process memory space.

### `DynamicLibrary.lookup<T>(symbolName)`
Looks up an exported symbol by string name in the loaded library's symbol table and returns a native memory pointer (`Pointer<T>`).

### `asFunction<DartFunctionType>()`
Converts a `Pointer<NativeFunction<NativeSignature>>` into an executable Dart function object. Automatically creates a trampoline that handles type conversion between Dart VM types and native C CPU registers/stack.

### `NativeFunction<T>`
A Dart FFI type marker representing a C function signature in native memory.

### `Int32` vs `Int64` vs `int`
- `Int32`: FFI type representing a signed 32-bit integer in C ABI (`int` in C on most platforms).
- `Int64`: FFI type representing a signed 64-bit integer in C ABI (`int64_t` / `long long` in C).
- `int`: Native Dart integer type (64-bit in 64-bit Dart VM).

### `extern "C"`
C++ linkage directive ensuring that standard C symbol names are used without C++ name mangling.

### `visibility("default")` / `__declspec(dllexport)`
Attributes telling the compiler and linker to expose the annotated function symbol in the dynamic library's public symbol table.

---

## Phase 2: String Handling & Memory Management

### `Pointer<Utf8>`
A Dart FFI pointer type representing a sequence of UTF-8 encoded bytes stored in unmanaged native memory.

### `toNativeUtf8()`
A `package:ffi` extension method that encodes a Dart `String` (UTF-16) into UTF-8 bytes in native unmanaged memory and appends a trailing null terminator byte (`\0`). The caller **must** explicitly free this memory using `calloc.free()`.

### `toDartString()`
A `package:ffi` extension method that reads a null-terminated UTF-8 byte array from native memory (`Pointer<Utf8>`) and decodes it into a managed Dart `String` (UTF-16).

### Null-Terminated String (`\0` / `0x00`)
The standard C string representation where a byte of value `0` marks the end of the character sequence. Necessary because raw C pointers (`char*`) store no length metadata.

### Memory Ownership Rules
- **Rule 1 (Dart Allocated)**: Any memory allocated by Dart (e.g., via `toNativeUtf8()` or `calloc`) **must** be freed by Dart using `calloc.free(ptr)`.
- **Rule 2 (C Allocated)**: Any memory allocated on the C heap (e.g., via `malloc()` inside C functions) **must** be freed using a custom C exporter like `free_string(ptr)`. Never pass a C `malloc` pointer to Dart's `calloc.free()`.

### `const char*` vs `char*`
- `const char*`: Read-only string pointer contract. Guarantees the function will not mutate the string. Safe to pass read-only string literals (`.rodata`).
- `char*`: Mutable string pointer used for in-place modifications or newly allocated heap memory buffers.

### Include Guards (`#ifndef` / `#define` / `#endif`)
C preprocessor directives in `.h` files that prevent header code from being compiled multiple times if included in several source files.

### `<ctype.h>`
Standard C library header containing character transformation functions like `toupper()` and `tolower()`.

---

## Native Debugging Techniques

### 1. `printf` Logging
Adding `printf` statements directly inside C source files. Output prints directly to standard output when running `dart run` or `dart test`.

### 2. Standalone C Driver
Compiling C source files with a temporary `main()` function using `clang` to verify native logic in isolation without Dart VM overhead.

### 3. Debugging with `LLDB`
Compiling the dynamic library with debug symbols (`clang -g`) and attaching `lldb` to the `dart` binary (`lldb -- dart test`) to set breakpoints and step line-by-line through C stack frames.

