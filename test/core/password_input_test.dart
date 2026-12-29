import 'package:flutter_boilerplate/core/utils/input/password_input.dart';
import 'package:flutter_test/flutter_test.dart';

PasswordInputValidationError? check(String value) =>
    PasswordInput.dirty(pinLenght: 8, value: value).error;

void main() {
  group('PasswordInput accepts what the on-screen rules promise', () {
    test('any special character counts, not just @\$!%*?&', () {
      for (final p in [
        'finds#2026', 'finds.2026', 'finds-2026', 'finds_2026',
        'finds^2026', 'finds~2026', 'finds(2026', 'finds/2026',
        'Finds@2026', 'finds!2026',
      ]) {
        expect(check(p), isNull, reason: p);
      }
    });

    test('lowercase-only letters are fine', () {
      expect(check('abcdef1#'), isNull);
    });

    test('rejects passwords that break the rules', () {
      expect(check(''), PasswordInputValidationError.empty);
      expect(check('ab1#'), isNotNull); // too short
      expect(check('abc1#xy'), isNotNull); // 7 characters
      expect(check('abcdefg#'), isNotNull); // no number
      expect(check('1234567#'), isNotNull); // no letter
      expect(check('abcdefg1'), isNotNull); // no special character
      expect(check('abc de1#'), isNotNull); // contains a space
    });
  });
}
