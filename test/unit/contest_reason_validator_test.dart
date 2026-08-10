import 'package:flutter_test/flutter_test.dart';
import 'package:kinetic_charges/features/maintenance/domain/services/contest_reason_validator.dart';

void main() {
  const validator = ContestReasonValidator();

  group('ContestReasonValidator', () {
    test('rejects a reason shorter than ten trimmed characters', () {
      expect(validator.isValid('   too short   '), isFalse);
    });

    test('accepts a reason containing ten trimmed characters', () {
      expect(validator.isValid('  1234567890  '), isTrue);
    });

    test('accepts a long wrapped explanation', () {
      expect(
        validator.isValid(
          'The damage was already visible when I collected the room keys.',
        ),
        isTrue,
      );
    });
  });
}
