import 'services/calculator_service.dart';

void main() {
  print('═══════════════════════════════════════════════════════════');
  print('  Flutter + C (FFI) Calculator Demo — Phase 1');
  print('═══════════════════════════════════════════════════════════');
  
  final service = CalculatorService();

  final sum = service.add(15, 27);
  print('• add(15, 27)         = $sum');

  final product = service.multiply(6, 7);
  print('• multiply(6, 7)      = $product');

  final fact5 = service.factorial(5);
  print('• factorial(5)        = $fact5');

  final fact10 = service.factorial(10);
  print('• factorial(10)       = $fact10');

  final factErr = service.factorial(-5);
  print('• factorial(-5) [err] = $factErr');
  
  final diff = service.subtract(10, 4);
  print('• subtract(10, 4)     = $diff');

  final diffErr = service.subtract(-5, 10);
  print('• subtract(-5, 10) [err] = $diffErr');

  final pow2to10 = service.power(2, 10);
  print('• power(2, 10)        = $pow2to10');

  final powErr = service.power(3, -1);
  print('• power(3, -1) [err]  = $powErr');
  
  print('═══════════════════════════════════════════════════════════');
  print('All native C functions called successfully via dart:ffi!');
}
