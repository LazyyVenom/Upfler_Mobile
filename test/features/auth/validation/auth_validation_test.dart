import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/validation/auth_validation.dart';

void main() {
  group('validateUsername', () {
    test('accepts lowercase handles with digits and underscores', () {
      expect(validateUsername('  Alice_01  '), isNull);
    });

    test('reports each rule with the website message', () {
      expect(validateUsername('   '), 'Username is required');
      expect(validateUsername('ab'), 'Username must be at least 3 characters');
      expect(
        validateUsername('a' * 26),
        'Username must be 25 characters or fewer',
      );
      expect(
        validateUsername('bad-name'),
        'Username can only contain letters, numbers, and underscores',
      );
      expect(validateUsername('Suggested'), 'Username is reserved');
      expect(validateUsername('deleted_abc'), 'Username is reserved');
    });
  });

  group('login validation', () {
    test('requires identifier and password', () {
      expect(validateLoginIdentifier(' '), 'Username or email is required');
      expect(validateLoginIdentifier('me@x.io'), isNull);
      expect(validateLoginPassword(''), 'Password is required');
      expect(validateLoginPassword('x'), isNull);
    });
  });
}
