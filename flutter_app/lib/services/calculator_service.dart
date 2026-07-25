import '../ffi/bindings/calculator_bindings.dart';
import '../ffi/dynamic_library_loader.dart';

/// High-level application service that exposes calculator operations.
/// Encapsulates FFI binding details from the caller.
class CalculatorService {
  final CalculatorBindings _bindings;

  /// Creates a service by loading the native library via [DynamicLibraryLoader].
  CalculatorService() : _bindings = CalculatorBindings(DynamicLibraryLoader.load());

  /// Creates a service with explicitly provided bindings (useful for testing).
  CalculatorService.withBindings(this._bindings);

  /// Computes the sum of [a] and [b] natively in C.
  int add(int a, int b) {
    return _bindings.add(a, b);
  }

  /// Computes the product of [a] and [b] natively in C.
  int multiply(int a, int b) {
    return _bindings.multiply(a, b);
  }

  /// Computes factorial of [n] natively in C.
  /// Returns -1 if [n] is negative.
  int factorial(int n) {
    return _bindings.factorial(n);
  }

  /// Subtracts [b] from [a] natively in C.
  int subtract(int a, int b) {
    return _bindings.subtract(a, b);
  }

  /// Computes [base] raised to the power of [exp] natively in C.
  /// Returns -1 if [exp] is negative.
  int power(int base, int exp) {
    return _bindings.power(base, exp);
  }
}
