import 'package:test/test.dart';
import '../lib/services/string_service.dart';

void main() {
  late StringService stringService;

  setUp(() {
    stringService = StringService();
  });

  group('Phase 2 FFI Tests — String Handling & Memory Management', () {
    group('getVersion()', () {
      test('returns static version string from C', () {
        expect(stringService.getVersion(), equals('1.0.0-phase2'));
      });
    });

    group('printMessage()', () {
      test('completes cleanly without throwing when passing string to C', () {
        expect(() => stringService.printMessage('Test message'), returnsNormally);
      });
    });

    group('reverseString()', () {
      test('reverses a standard string', () {
        expect(stringService.reverseString('hello'), equals('olleh'));
      });

      test('reverses a single character', () {
        expect(stringService.reverseString('A'), equals('A'));
      });

      test('reverses an empty string', () {
        expect(stringService.reverseString(''), equals(''));
      });

      test('reverses string with spaces and punctuation', () {
        expect(stringService.reverseString('FFI 2026!'), equals('!6202 IFF'));
      });
    });
  });
}
