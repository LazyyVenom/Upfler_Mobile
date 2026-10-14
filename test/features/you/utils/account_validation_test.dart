import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/you/utils/account_validation.dart';

void main() {
  test('validateUsername enforces length, charset and reserved names', () {
    expect(validateUsername('  '), 'Username is required');
    expect(validateUsername('ab'), 'Username must be at least 3 characters');
    expect(
      validateUsername('a' * 26),
      'Username must be 25 characters or fewer',
    );
    expect(
      validateUsername('bad-name'),
      'Username can only contain letters, numbers, and underscores',
    );
    expect(validateUsername('Profile'), 'Username is reserved');
    expect(validateUsername('deleted_123'), 'Username is reserved');
    expect(validateUsername('Ada_01'), isNull);
  });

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
