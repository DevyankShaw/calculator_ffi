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
