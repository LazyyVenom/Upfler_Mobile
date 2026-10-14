import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/you/utils/account_validation.dart';

void main() {
  test('name validators trim and bound lengths', () {
    expect(validateFirstName('   '), 'First name is required');
    expect(
      validateFirstName('a' * 51),
      'First name must be 50 characters or fewer',
    );
    expect(validateLastName('a' * 50), isNull);
    expect(
      validateLastName('a' * 51),
      'Last name must be 50 characters or fewer',
    );
  });

  test('validateNewPassword requires eight characters', () {
    expect(
      validateNewPassword('1234567'),
      'New password must be at least 8 characters',
    );
    expect(validateNewPassword('12345678'), isNull);
  });
}
