import 'package:test/test.dart';
import 'package:flutter_app/services/string_service.dart';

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

    group('toUppercase()', () {
      test('converts lowercase string to uppercase', () {
        expect(stringService.toUppercase('hello'), equals('HELLO'));
      });

      test('converts mixed-case string to uppercase', () {
        expect(stringService.toUppercase('Flutter FFI'), equals('FLUTTER FFI'));
      });

      test('handles strings with numbers and punctuation', () {
        expect(stringService.toUppercase('Dart 3.10!'), equals('DART 3.10!'));
      });

      test('converts empty string to empty string', () {
        expect(stringService.toUppercase(''), equals(''));
      });

      test('returns uppercase string unchanged', () {
        expect(stringService.toUppercase('ALREADY UPPER'), equals('ALREADY UPPER'));
      });
    });

    group('countVowels()', () {
      test('counts vowels in simple lowercase string', () {
        expect(stringService.countVowels('hello'), equals(2)); // e, o
      });

      test('counts vowels in mixed-case string', () {
        expect(stringService.countVowels('Programming Is Fun'), equals(5)); // o, a, i, I, u
      });

      test('handles strings with no vowels', () {
        expect(stringService.countVowels('rhythm myths'), equals(0));
      });

      test('counts all vowels in comprehensive test string', () {
        expect(
          stringService.countVowels('Education is the key to success'),
          equals(11), // E, u, a, i, o, i, e, e, e, o, e, u, e
        );
      });

      test('handles empty string', () {
        expect(stringService.countVowels(''), equals(0));
      });
    });
  });
}
