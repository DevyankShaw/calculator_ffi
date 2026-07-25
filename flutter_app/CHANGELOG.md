# Changelog

## [1.0.0] - Phase 1 Initial Release

### Added
- Native FFI bindings for `add`, `multiply`, `factorial`, `subtract`, and `power`.
- Platform-aware dynamic library loader searching parent directories for `native/build/`.
- High-level `CalculatorService` and `main.dart` demo app.
- Full unit test suite in `test/calculator_ffi_test.dart` for all 5 native operations.

### Refactored
- Simplified symbol bindings using `lookupFunction()`.
