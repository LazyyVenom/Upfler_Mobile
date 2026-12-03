import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';

void main() {
  test('opens the Google login URL with a PKCE challenge', () async {
    String? openedUrl;
    String? openedScheme;
    final result = await requestGoogleCode((url, scheme) async {
      openedUrl = url;
      openedScheme = scheme;
      return 'upfler://auth?code=abc';
    });

    expect(result?.code, 'abc');
    final verifier = result!.verifier;
    expect(verifier, matches(RegExp(r'^[A-Za-z0-9\-._~]{64}$')));
    final opened = Uri.parse(openedUrl!);
    expect(
      '${opened.scheme}://${opened.authority}${opened.path}',
      '${Env.apiBaseUrl}/auth/google/login',
    );
    expect(opened.queryParameters, {
      'platform': 'mobile',
      'code_challenge': codeChallengeFor(verifier),
    });
    expect(openedScheme, 'upfler');
  });

  test('code challenge is the unpadded base64url SHA-256 of the verifier', () {
    expect(
      codeChallengeFor('dBjftJeZ4CVP-mJ0kTB5xqFp1xVfYMl6_JkGFG0OfLE'),
      'MeHvMKAt6yLJHHSDCQGBV73rtlnBej7seGsfTTMOMPo',
    );
  });

  test('each sign in uses a fresh verifier', () {
    expect(createCodeVerifier(), isNot(createCodeVerifier()));
  });

  test('rejects callbacks other than upfler://auth', () {
    for (final url in [
      'upfler://evil?code=abc',
      'upfler://auth/callback?code=abc',
      'other://auth?code=abc',
    ]) {
      expect(() => googleCodeFrom(url), throwsA(isA<GoogleAuthException>()));
    }
  });

  test('shows the email collision reason', () {
    expect(
      () => googleCodeFrom('upfler://auth?error=email_exists'),
      throwsA(
        isA<GoogleAuthException>().having(
          (e) => e.message,
          'message',
          'An account with this email exists. Log in with your password.',
        ),
      ),
    );
  });

  test('returns null when the user cancels the sheet', () async {
    final result = await requestGoogleCode(
      (url, scheme) async => throw PlatformException(code: 'CANCELED'),
    );

    expect(result, isNull);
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
      requestGoogleCode((url, scheme) async => 'upfler://auth?error=no_email'),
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
    final result = await requestGoogleCode(
      (url, scheme) async => 'upfler://auth?error=access_denied',
    );
    expect(result, isNull);
  });

  test('treats a callback without a code as a failure', () {
    expect(
      () => googleCodeFrom('upfler://auth'),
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
