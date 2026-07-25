import 'dart:ffi';

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for add()
// 
// C Declaration:
//   int add(int a, int b);
//
// Native Function Signature (C ABI):
//   - Int32 specifies exact 32-bit signed integer size in memory.
//   - NativeFunction<...> tells Dart FFI how C expects arguments on the stack/registers.
//
// Dart Function Signature:
//   - int is Dart's arbitrary-precision integer type.
//   - Describes how the Dart VM exposes the function to Dart code.
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeAdd = Int32 Function(Int32 a, Int32 b);
typedef DartAdd = int Function(int a, int b);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for multiply()
//
// C Declaration:
//   int multiply(int a, int b);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeMultiply = Int32 Function(Int32 a, Int32 b);
typedef DartMultiply = int Function(int a, int b);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for factorial()
//
// C Declaration:
//   int factorial(int n);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeFactorial = Int32 Function(Int32 n);
typedef DartFactorial = int Function(int n);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for subtract()
//
// C Declaration:
//   int subtract(int a, int b);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativeSubtract = Int32 Function(Int32 a, Int32 b);
typedef DartSubtract = int Function(int a, int b);

// ═══════════════════════════════════════════════════════════════════════════
// Typedef Mappings for power()
//
// C Declaration:
//   int power(int base, int exp);
// ═══════════════════════════════════════════════════════════════════════════
typedef NativePower = Int32 Function(Int32 base, Int32 exp);
typedef DartPower = int Function(int base, int exp);


/// Handwritten C FFI Bindings for calculator dynamic library.
///
/// Maps raw C symbols loaded via [DynamicLibrary] into Dart function references.
class CalculatorBindings {
  final DartAdd add;
  final DartMultiply multiply;
  final DartFactorial factorial;
  final DartSubtract subtract;
  final DartPower power;

  /// Binds exported functions from [library] into Dart invocable functions.
  CalculatorBindings(DynamicLibrary library)
      : add = library.lookupFunction<NativeAdd, DartAdd>('add'),
        multiply = library
            .lookupFunction<NativeMultiply, DartMultiply>('multiply'),
        factorial = library
            .lookupFunction<NativeFactorial, DartFactorial>('factorial'),
        subtract = library
            .lookupFunction<NativeSubtract, DartSubtract>('subtract'),
        power = library.lookupFunction<NativePower, DartPower>('power');
}
