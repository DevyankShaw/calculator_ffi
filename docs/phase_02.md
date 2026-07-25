# Phase 2: String Handling & Memory Management

Welcome to Phase 2 of your **Flutter + C (FFI)** learning journey! In this phase, we move beyond fixed-size primitives (`Int32`, `int`) to handle dynamic string data (`const char*`, `Pointer<Utf8>`) and learn the critical principles of native heap memory allocation and deallocation.

---

## 1. Theory: Dart Strings vs C Strings

### 1.1 Memory Representations

| Characteristic | Dart String | C String (`char*` / `const char*`) |
|----------------|-------------|------------------------------------|
| **Encoding** | UTF-16 code units | UTF-8 byte sequence |
| **Length Storage** | Length stored in object header | Explicit null-terminator byte (`\0` / `0x00`) at end |
| **Memory Region** | Dart VM Managed Heap (Garbage-Collected) | Unmanaged Stack, Heap, or Static Read-Only Data |
| **Lifetime** | Automatically reclaimed by Dart GC | Manually managed (`malloc` / `free`) |

### 1.2 Why can't Dart pass a `String` directly to C?
The Dart VM stores `String` instances as GC-managed UTF-16 objects. Passing a Dart `String` directly to C is impossible because:
1. C expects UTF-8 bytes terminated by a `\0` byte.
2. The Dart GC can move objects around in memory during execution, which would invalidate any raw pointer C holds onto.

To bridge Dart strings to C, we must explicitly allocate a contiguous block of native memory, encode the string into UTF-8 bytes, append `\0`, and pass the resulting native memory pointer (`Pointer<Utf8>`) to C.

---

## 2. Memory Ownership & The 3 Golden Rules

Because the Dart Garbage Collector cannot inspect or free memory allocated on the native C heap, memory leaks will occur if native memory is not explicitly freed.

Follow these 3 Golden Rules of FFI Memory Ownership:

```
┌─────────────────────────────────────────────────────────────────────────┐
│                      GOLDEN RULES OF FFI MEMORY                         │
├─────────────────────────────────────────────────────────────────────────┤
│ Rule 1: Who allocates must free!                                        │
│         If Dart calls string.toNativeUtf8(), Dart MUST free it via     │
│         calloc.free(ptr).                                               │
│                                                                         │
│ Rule 2: If C allocates on heap (malloc), C must provide a free function │
│         (free_string(ptr)) or Dart must free it via calloc.free(ptr).  │
│                                                                         │
│ Rule 3: Static/literal strings in C (const char* "v1.0") live in static │
│         read-only memory. NEVER attempt to free a static string pointer!│
└─────────────────────────────────────────────────────────────────────────┘
```

### 2.1 Heap Memory Flow Diagram

```
[Dart Realm]
  │
  ├── 1. string.toNativeUtf8()
  │      ├─► Allocates native memory block via calloc (Heap)
  │      └─► Encodes UTF-8 bytes: ['H','e','l','l','o','\0']
  │
[Native Boundary]
  │
  ├── 2. Pass Pointer<Utf8> to C native function
  │
[C Realm]
  │
  ├── 3. Executes char* reverse_string(const char* str)
  │      ├─► Allocates NEW native memory block via malloc(len + 1)
  │      ├─► Reverses bytes: ['o','l','l','e','H','\0']
  │      └─► Returns Pointer<Utf8> result to Dart
  │
[Dart Realm Cleanup]
  │
  ├── 4. resultPtr.toDartString() ──► Converts UTF-8 to Dart String
  ├── 5. free_string(resultPtr)   ──► Frees C-allocated heap memory (Rule 2)
  └── 6. calloc.free(inputPtr)    ──► Frees Dart-allocated native string (Rule 1)
```

---

## 3. Typedef Mappings for `Pointer<Utf8>`

`package:ffi` introduces the `Utf8` structural type. In `dart:ffi`, strings are represented as `Pointer<Utf8>`.

```c
// C Declaration:
char* reverse_string(const char* str);
void free_string(char* ptr);
```

```dart
// Dart FFI Bindings:
typedef NativeReverseString = Pointer<Utf8> Function(Pointer<Utf8> str);
typedef DartReverseString   = Pointer<Utf8> Function(Pointer<Utf8> str);

typedef NativeFreeString = Void Function(Pointer<Utf8> ptr);
typedef DartFreeString   = void Function(Pointer<Utf8> ptr);
```

---

## 4. Implementation Walkthrough

### 4.1 Native C Source ([strings.h](../native/include/strings.h) & [strings.c](../native/src/strings.c))
1. `print_message`: Receives `const char*`, prints with `printf`.
2. `get_version`: Returns static literal `"1.0.0-phase2"`.
3. `reverse_string`: Calculates length, allocates `malloc(len + 1)`, writes reversed characters, appends `\0`, and returns pointer.
4. `free_string`: Frees heap memory via `free(ptr)`.

### 4.2 FFI Bindings ([string_bindings.dart](../flutter_app/lib/ffi/bindings/string_bindings.dart))
Maps string symbols using `library.lookupFunction<NativeSignature, DartSignature>()`.

### 4.3 High-Level Service ([string_service.dart](../flutter_app/lib/services/string_service.dart))
Demonstrates defensive memory cleanup using `try...finally`:

```dart
String reverseString(String input) {
  final Pointer<Utf8> inputPtr = input.toNativeUtf8();
  try {
    final Pointer<Utf8> resultPtr = _bindings.reverseString(inputPtr);
    if (resultPtr == nullptr) {
      throw StateError('Allocation failed in C');
    }
    try {
      return resultPtr.toDartString();
    } finally {
      _bindings.freeString(resultPtr); // Rule 2: Free C heap allocation
    }
  } finally {
    calloc.free(inputPtr); // Rule 1: Free Dart native allocation
  }
}
```

---

## 5. Unit Testing

Phase 2 unit tests in [`string_ffi_test.dart`](../flutter_app/test/string_ffi_test.dart) verify string conversions and reversal:

```bash
# Compile native library with strings module
bash native/scripts/build_native.sh

# Run all test suites
cd flutter_app && dart test
```

---

## 6. Common Mistakes & Debugging Tips

| Pitfall | Cause | Solution |
|---------|-------|----------|
| **Memory Leak** | Forgetting to call `calloc.free(ptr)` after `.toNativeUtf8()`. | Always wrap native pointer operations in `try...finally`. |
| **Double Free / Segmentation Fault** | Calling `calloc.free()` on a pointer returned by C static literal (`get_version`). | Never free static string pointers or memory you didn't allocate. |
| **Use After Free** | Accessing `ptr.toDartString()` *after* `calloc.free(ptr)` has already executed. | Read data into Dart objects *before* entering the `finally` block that frees native memory. |
| **Missing Null Terminator** | Constructing a C byte array manually without appending `\0`. | `toNativeUtf8()` appends `\0` automatically. In C functions, always ensure `str[len] = '\0'`. |

---

## 7. 🏋️ Hands-on Challenge for You!

Consolidate your Phase 2 string & memory management skills with this exercise:

### Task: Add `to_uppercase` and `count_vowels` native functions

1. Open [`native/include/strings.h`](../native/include/strings.h) and declare:
   - `EXPORT char* to_uppercase(const char* str);` (allocate new heap string in C, convert ASCII chars to uppercase using `toupper()`, return pointer).
   - `EXPORT int count_vowels(const char* str);` (count vowels 'a','e','i','o','u' case-insensitively, return integer count).
2. Implement both functions in [`native/src/strings.c`](../native/src/strings.c).
3. Re-run `bash native/scripts/build_native.sh`.
4. Add bindings in [`string_bindings.dart`](../flutter_app/lib/ffi/bindings/string_bindings.dart).
5. Expose `toUppercase(String)` and `countVowels(String)` in [`string_service.dart`](../flutter_app/lib/services/string_service.dart). Ensure proper `try...finally` memory cleanup!
6. Add unit tests in [`test/string_ffi_test.dart`](../flutter_app/test/string_ffi_test.dart) and run `dart test`!
