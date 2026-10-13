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

  group('validateSignupField', () {
    test('names required first and last name messages', () {
      expect(
        validateSignupField(SignupField.firstName, '  '),
        'First name is required',
      );
      expect(validateSignupField(SignupField.firstName, 'John'), isNull);
      expect(
        validateSignupField(SignupField.lastName, 'x' * 51),
        'Last name must be 50 characters or fewer',
      );
      expect(validateSignupField(SignupField.lastName, ''), isNull);
    });

    test('validates email shape after trimming', () {
      expect(validateSignupField(SignupField.email, ''), 'Email is required');
      expect(
        validateSignupField(SignupField.email, 'nope'),
        'Enter a valid email address',
      );
      expect(validateSignupField(SignupField.email, ' a@b.co '), isNull);
    });

    test('applies password rules in website order', () {
      String? check(String value) =>
          validateSignupField(SignupField.password, value);
      expect(check(''), 'Password is required');
      expect(check('Abc12'), 'Password must be at least 8 characters');
      expect(check('a' * 71 + 'A1'), 'Password is too long');
      expect(
        check('abcdefg1'),
        'Password must contain at least one uppercase letter',
      );
      expect(
        check('ABCDEFG1'),
        'Password must contain at least one lowercase letter',
      );
      expect(check('Abcdefgh'), 'Password must contain at least one number');
      expect(check('Abcdefg1'), isNull);
    });

    test('checks confirm password against the password', () {
      expect(
        validateSignupField(SignupField.confirmPassword, ''),
        'Please confirm your password',
      );
      expect(
        validateSignupField(
          SignupField.confirmPassword,
          'Abcdefg2',
          password: 'Abcdefg1',
        ),
        'Passwords do not match',
      );
      expect(
        validateSignupField(
          SignupField.confirmPassword,
          'Abcdefg1',
          password: 'Abcdefg1',
        ),
        isNull,
      );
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
