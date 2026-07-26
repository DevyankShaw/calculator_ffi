# Changelog

## [1.1.0] - Phase 2: String Handling

### Added
- `StringService` and `StringBindings` handling native `Pointer<Utf8>` string marshalling.
- Integration of string reversal, uppercase conversion (`to_uppercase`), vowel counting (`count_vowels`), static string reading, and native printing.
- `test/string_ffi_test.dart` test suite (16 tests for string operations).

## [1.0.0] - Phase 1 Initial Release

### Added
- Native FFI bindings for `add`, `multiply`, `factorial`, `subtract`, and `power`.
- Platform-aware dynamic library loader searching parent directories for `native/build/`.
- High-level `CalculatorService` and `main.dart` demo app.
- Full unit test suite in `test/calculator_ffi_test.dart` for all 5 native operations.

### Refactored
- Simplified symbol bindings using `lookupFunction()`.
