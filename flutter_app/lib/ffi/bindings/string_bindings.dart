import 'dart:ffi';
import 'package:ffi/ffi.dart';

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for print_message()
//
// C Declaration:
//   void print_message(const char* message);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativePrintMessage = Void Function(Pointer<Utf8> message);
typedef DartPrintMessage = void Function(Pointer<Utf8> message);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for get_version()
//
// C Declaration:
//   const char* get_version(void);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeGetVersion = Pointer<Utf8> Function();
typedef DartGetVersion = Pointer<Utf8> Function();

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for reverse_string()
//
// C Declaration:
//   char* reverse_string(const char* str);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeReverseString = Pointer<Utf8> Function(Pointer<Utf8> str);
typedef DartReverseString = Pointer<Utf8> Function(Pointer<Utf8> str);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for free_string()
//
// C Declaration:
//   void free_string(char* ptr);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeFreeString = Void Function(Pointer<Utf8> ptr);
typedef DartFreeString = void Function(Pointer<Utf8> ptr);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for to_uppercase()
//
// C Declaration:
//   char* to_uppercase(char* str);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeToUppercase = Pointer<Utf8> Function(Pointer<Utf8> str);
typedef DartToUppercase = Pointer<Utf8> Function(Pointer<Utf8> str);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for count_vowels()
//
// C Declaration:
//   int count_vowels(const char* str);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeCountVowels = Int32 Function(Pointer<Utf8> str);
typedef DartCountVowels = int Function(Pointer<Utf8> str);


/// Handwritten FFI Bindings for C string manipulation functions.
class StringBindings {
  final DartPrintMessage printMessage;
  final DartGetVersion getVersion;
  final DartReverseString reverseString;
  final DartFreeString freeString;
  final DartToUppercase toUppercase;
  final DartCountVowels countVowels;

  /// Binds string functions from [library] into Dart functions.
  StringBindings(DynamicLibrary library)
      : printMessage = library
            .lookupFunction<NativePrintMessage, DartPrintMessage>('print_message'),
        getVersion = library
            .lookupFunction<NativeGetVersion, DartGetVersion>('get_version'),
        reverseString = library
            .lookupFunction<NativeReverseString, DartReverseString>('reverse_string'),
        freeString = library
            .lookupFunction<NativeFreeString, DartFreeString>('free_string'),
        toUppercase = library
            .lookupFunction<NativeToUppercase, DartToUppercase>('to_uppercase'),
        countVowels = library
            .lookupFunction<NativeCountVowels, DartCountVowels>('count_vowels');
}
