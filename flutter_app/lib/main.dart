import 'services/calculator_service.dart';
import 'services/string_service.dart';

void main() {
  print('═══════════════════════════════════════════════════════════');
  print('  Flutter + C (FFI) Calculator Demo — Phase 1 & Phase 2');
  print('═══════════════════════════════════════════════════════════');
  
  // ─── Phase 1: Arithmetic Operations ─────────────────────
  final calcService = CalculatorService();

  print('\n[Phase 1: Primitive Arithmetic]');
  print('• add(15, 27)         = ${calcService.add(15, 27)}');
  print('• multiply(6, 7)      = ${calcService.multiply(6, 7)}');
  print('• factorial(5)        = ${calcService.factorial(5)}');
  print('• subtract(10, 4)     = ${calcService.subtract(10, 4)}');
  print('• power(2, 10)        = ${calcService.power(2, 10)}');

  // ─── Phase 2: String Handling & Memory Management ───────
  final strService = StringService();

  print('\n[Phase 2: String Handling & Memory Management]');
  
  // 1. Get static version string
  final version = strService.getVersion();
  print('• getVersion()        = "$version"');

  // 2. Pass string to native C print
  print('• Calling printMessage()...');
  strService.printMessage('Hello from Dart FFI String Marshaller!');

  // 3. Dynamic reverse string in native C heap
  const sample = 'Flutter + C FFI';
  final reversed = strService.reverseString(sample);
  print('• reverseString("$sample") = "$reversed"');

  // 4. Dynamic uppercase string in native C heap
  const upperSample = 'Hello FFI!';
  final uppercased = strService.toUppercase(upperSample);
  print('• toUppercase("$upperSample") = "$uppercased"');

  // 5. Count vowels in string via C
  const vowelSample = 'Programming Is Fun';
  final vowelCount = strService.countVowels(vowelSample);
  print('• countVowels("$vowelSample") = $vowelCount');

  print('\n═══════════════════════════════════════════════════════════');
  print('All native arithmetic & string functions executed cleanly!');
}
