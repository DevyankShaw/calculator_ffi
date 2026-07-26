import 'package:test/test.dart';
import 'package:flutter_app/services/calculator_service.dart';

void main() {
  late CalculatorService calculator;

  setUp(() {
    calculator = CalculatorService();
  });

  group('Phase 1 FFI Tests — Simple Exported Functions', () {
    group('add()', () {
      test('adds two positive numbers', () {
        expect(calculator.add(10, 20), equals(30));
      });

      test('adds positive and negative numbers', () {
        expect(calculator.add(-15, 25), equals(10));
      });

      test('adds zeroes', () {
        expect(calculator.add(0, 0), equals(0));
      });
    });

    group('multiply()', () {
      test('multiplies positive numbers', () {
        expect(calculator.multiply(6, 7), equals(42));
      });

      test('multiplies by zero', () {
        expect(calculator.multiply(999, 0), equals(0));
      });

      test('multiplies negative numbers', () {
        expect(calculator.multiply(-4, -5), equals(20));
      });
    });

    group('factorial()', () {
      test('computes factorial of 0', () {
        expect(calculator.factorial(0), equals(1));
      });

      test('computes factorial of 1', () {
        expect(calculator.factorial(1), equals(1));
      });

      test('computes factorial of 5', () {
        expect(calculator.factorial(5), equals(120));
      });

      test('computes factorial of 10', () {
        expect(calculator.factorial(10), equals(3628800));
      });

      test('returns -1 for negative numbers (error state)', () {
        expect(calculator.factorial(-3), equals(-1));
      });
    });

    group('subtract()', () {
      test('subtracts positive numbers', () {
        expect(calculator.subtract(10, 4), equals(6));
      });

      test('subtracts negative numbers', () {
        expect(calculator.subtract(-4, -10), equals(6));
      });

      test('subtracts zero', () {
        expect(calculator.subtract(5, 0), equals(5));
      });
    });

    group('power()', () {
      test('raises positive base to positive exponent', () {
        expect(calculator.power(5, 2), equals(25));
      });

      test('raises base to power of 0', () {
        expect(calculator.power(10, 0), equals(1));
      });

      test('raises base to power of 1', () {
        expect(calculator.power(7, 1), equals(7));
      });

      test('raises 2 to power of 10', () {
        expect(calculator.power(2, 10), equals(1024));
      });

      test('returns -1 for negative exponent', () {
        expect(calculator.power(3, -1), equals(-1));
      });
    }); 
  });
}
