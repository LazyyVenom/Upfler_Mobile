import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/models/google_mobile_request.dart';
import 'package:upfler_mobile/features/auth/models/login_request.dart';
import 'package:upfler_mobile/features/auth/models/register_request.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

import '../../../support/fake_responder_adapter.dart';

const _tokenJson = {
  'access_token': 'access-1',
  'refresh_token': 'refresh-1',
  'token_type': 'bearer',
};

void main() {
  group('AuthRepository', () {
    test(
      'login posts identifier and password as JSON and parses tokens',
      () async {
        final adapter = FakeResponderAdapter.json(_tokenJson);
        final repo = AuthRepository(buildFakeDio(adapter));

        final token = await repo.login(
          const LoginRequest(identifier: 'ada', password: 'password123'),
        );

        expect(adapter.last.method, 'POST');
        expect(adapter.last.uri.path, '/auth/login');
        expect(adapter.last.data, {
          'identifier': 'ada',
          'password': 'password123',
        });
        expect(
          token,
          const Token(accessToken: 'access-1', refreshToken: 'refresh-1'),
        );
      },
    );

    test('register posts the account fields and parses tokens', () async {
      final adapter = FakeResponderAdapter.json(_tokenJson);
      final repo = AuthRepository(buildFakeDio(adapter));

      final token = await repo.register(
        const RegisterRequest(
          email: 'ada@example.com',
          username: 'ada',
          firstName: 'Ada',
          lastName: 'Lovelace',
          password: 'password123',
        ),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/auth/register');
      expect(adapter.last.data, {
        'email': 'ada@example.com',
        'username': 'ada',
        'first_name': 'Ada',
        'last_name': 'Lovelace',
        'password': 'password123',
      });
      expect(token.accessToken, 'access-1');
    });

    test('register defaults last name to an empty string', () async {
      final adapter = FakeResponderAdapter.json(_tokenJson);
      final repo = AuthRepository(buildFakeDio(adapter));

      await repo.register(
        const RegisterRequest(
          email: 'ada@example.com',
          username: 'ada',
          firstName: 'Ada',
          password: 'password123',
        ),
      );

      expect(adapter.last.data, containsPair('last_name', ''));
    });

    test('loginWithGoogle posts the id token and parses tokens', () async {
      final adapter = FakeResponderAdapter.json(_tokenJson);
      final repo = AuthRepository(buildFakeDio(adapter));

      final token = await repo.loginWithGoogle(
        const GoogleMobileRequest(idToken: 'google-id-token'),
      );

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/auth/google/mobile');
      expect(adapter.last.data, {'id_token': 'google-id-token'});
      expect(token.refreshToken, 'refresh-1');
    });

    test('token_type falls back to bearer when absent', () {
      final token = Token.fromJson({'access_token': 'a', 'refresh_token': 'r'});
      expect(token.tokenType, 'bearer');
    });
  });
}
