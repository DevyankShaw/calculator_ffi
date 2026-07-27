import 'dart:ffi';
import 'package:ffi/ffi.dart';
import '../ffi/bindings/string_bindings.dart';
import '../ffi/dynamic_library_loader.dart';

/// High-level Dart service exposing C string manipulation features.
/// Ensures proper allocation, conversion, and freeing of native UTF-8 memory.
class StringService {
  final StringBindings _bindings;

  /// Creates a service by loading the native dynamic library.
  StringService() : _bindings = StringBindings(DynamicLibraryLoader.load());

  /// Creates a service with custom bindings (useful for testing).
  StringService.withBindings(this._bindings);

  /// Passes a Dart string to C to print to stdout natively.
  /// Converts Dart String to Pointer<Utf8>, calls C, and frees native memory in finally block.
  void printMessage(String message) {
    final Pointer<Utf8> messagePtr = message.toNativeUtf8();
    try {
      _bindings.printMessage(messagePtr);
    } finally {
      calloc.free(messagePtr); // Rule 1: Dart allocated messagePtr, so Dart frees it!
    }
  }

  /// Returns a constant version string from C.
  /// Demonstrates reading static C strings: caller MUST NOT free static memory.
  String getVersion() {
    final Pointer<Utf8> versionPtr = _bindings.getVersion();
    // Rule 3: Static string in C read-only memory space — convert to Dart String without freeing!
    return versionPtr.toDartString();
  }

  /// Passes a Dart string to C, which reverses it into newly allocated heap memory.
  /// Reads the result back into Dart and cleans up native memory safely.
  String reverseString(String input) {
    final Pointer<Utf8> inputPtr = input.toNativeUtf8();
    try {
      final Pointer<Utf8> resultPtr = _bindings.reverseString(inputPtr);
      if (resultPtr == nullptr) {
        throw StateError('C function reverse_string failed to allocate memory.');
      }
      try {
        return resultPtr.toDartString();
      } finally {
        _bindings.freeString(resultPtr); // Rule 2: C allocated resultPtr, so we free it via C's free_string()!
      }
    } finally {
      calloc.free(inputPtr); // Rule 1: Dart allocated inputPtr, so Dart frees it!
    }
  }

  /// Converts a Dart string to uppercase using C.
  String toUppercase(String input) {
    // 1. Convert Dart String → native UTF-8 memory
    final Pointer<Utf8> inputPtr = input.toNativeUtf8();

    try {
      // 2. Call C: to_uppercase(inputPtr)
      final Pointer<Utf8> resultPtr = _bindings.toUppercase(inputPtr);

      // 3. Check for NULL (C failed to allocate)
      if (resultPtr == nullptr) {
        throw StateError('C function to_uppercase failed to allocate memory.');
      }

      // 4. Inner try-finally to free C-allocated memory
      try {
        return resultPtr.toDartString(); // Convert result back to Dart String
      } finally {
        _bindings.freeString(resultPtr); // Rule 2: Free C heap allocation
      }
    } finally {
      calloc.free(inputPtr); // Rule 1: Free Dart native allocation
    }
  }

  int countVowels(String input) {
    // 1. Convert Dart String → native UTF-8 memory
    final Pointer<Utf8> inputPtr = input.toNativeUtf8();

    try {
      // 2. Call C: count_vowels(inputPtr)
      return _bindings.countVowels(inputPtr); // returns int → no need for inner try-finally
    } finally {
      calloc.free(inputPtr); // Rule 1: Free Dart native allocation
    }
  }
}
