import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

import '../../../support/fake_responder_adapter.dart';

const _tokenJson = {
  'access_token': 'access-1',
  'refresh_token': 'refresh-1',
  'token_type': 'bearer',
};

void main() {
  group('AuthRepository', () {
    test('exchangeGoogleCode posts the code and verifier', () async {
      final adapter = FakeResponderAdapter.json(_tokenJson);
      final repo = AuthRepository(buildFakeDio(adapter));

      final token = await repo.exchangeGoogleCode('one-time-code', 'verifier');

      expect(adapter.last.method, 'POST');
      expect(adapter.last.uri.path, '/auth/google/exchange');
      expect(adapter.last.data, {
        'code': 'one-time-code',
        'code_verifier': 'verifier',
      });
      expect(
        token,
        const Token(accessToken: 'access-1', refreshToken: 'refresh-1'),
      );
    });

    test('watchDeviceToken asks for a watch session', () async {
      final adapter = FakeResponderAdapter.json({
        'access_token': 'wa',
        'refresh_token': 'wr',
      });
      final repo = AuthRepository(buildFakeDio(adapter));

      final token = await repo.watchDeviceToken();

      expect(adapter.last.uri.path, '/auth/device-token');
      expect(adapter.last.data, {'client': 'watch'});
      expect(token.refreshToken, 'wr');
    });

    test('logout posts the refresh token', () async {
      final adapter = FakeResponderAdapter.json(null, status: 204);
      final repo = AuthRepository(buildFakeDio(adapter));

      await repo.logout('r1');

      expect(adapter.last.uri.path, '/auth/logout');
      expect(adapter.last.data, {'refresh_token': 'r1'});
    });

    test('token_type falls back to bearer when absent', () {
      final token = Token.fromJson({'access_token': 'a', 'refresh_token': 'r'});
      expect(token.tokenType, 'bearer');
    });
  });
}
