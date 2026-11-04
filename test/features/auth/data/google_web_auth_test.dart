import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';

void main() {
  test('opens the backend Google start URL with the upfler scheme', () async {
    String? openedUrl;
    String? openedScheme;
    final code = await requestGoogleCode((url, scheme) async {
      openedUrl = url;
      openedScheme = scheme;
      return 'upfler://auth/callback?code=abc';
    });

    expect(code, 'abc');
    expect(openedUrl, '${Env.apiBaseUrl}/auth/google?platform=mobile');
    expect(openedScheme, 'upfler');
  });

  test('returns null when the user cancels the sheet', () async {
    final code = await requestGoogleCode(
      (url, scheme) async => throw PlatformException(code: 'CANCELED'),
    );

    expect(code, isNull);
  });

  test('rethrows other platform errors', () async {
    expect(
      requestGoogleCode(
        (url, scheme) async => throw PlatformException(code: 'EXPLODED'),
      ),
      throwsA(isA<PlatformException>()),
    );
  });

  test('throws the backend error reason', () async {
    expect(
      requestGoogleCode(
        (url, scheme) async => 'upfler://auth/callback?error=no_email',
      ),
      throwsA(
        isA<GoogleAuthException>()
            .having((e) => e.reason, 'reason', 'no_email')
            .having(
              (e) => e.message,
              'message',
              'Your Google account has no email address',
            ),
      ),
    );
  });

  test('treats cancelling on the Google page like closing the sheet', () async {
    final code = await requestGoogleCode(
      (url, scheme) async => 'upfler://auth/callback?error=access_denied',
    );
    expect(code, isNull);
  });

  test('treats a callback without a code as a failure', () {
    expect(
      () => googleCodeFrom('upfler://auth/callback'),
      throwsA(
        isA<GoogleAuthException>().having(
          (e) => e.message,
          'message',
          'Google sign-in failed',
        ),
      ),
    );
  });

  test('maps each backend reason to a short message', () {
    expect(
      const GoogleAuthException('account_inactive').message,
      'This account is not active',
    );
    expect(
      const GoogleAuthException('email_not_verified').message,
      'Your Google email is not verified',
    );
    expect(
      const GoogleAuthException('oauth_failed').message,
      'Google sign-in failed',
    );
  });
}
