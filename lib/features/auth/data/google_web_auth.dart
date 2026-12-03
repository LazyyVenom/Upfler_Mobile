import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/config/env.dart';

const googleCallbackScheme = 'upfler';
const googleCallbackHost = 'auth';

typedef AuthSheet = Future<String> Function(
  String url,
  String callbackUrlScheme,
);

Future<String> _systemAuthSheet(String url, String callbackUrlScheme) {
  return FlutterWebAuth2.authenticate(
    url: url,
    callbackUrlScheme: callbackUrlScheme,
  );
}

final authSheetProvider = Provider<AuthSheet>((ref) => _systemAuthSheet);

class GoogleAuthException implements Exception {
  const GoogleAuthException(this.reason);

  final String reason;

  String get message => switch (reason) {
    'account_inactive' => 'This account is not active',
    'no_email' => 'Your Google account has no email address',
    'email_not_verified' => 'Your Google email is not verified',
    'email_exists' =>
      'An account with this email exists. Log in with your password.',
    _ => 'Google sign-in failed',
  };

  @override
  String toString() => 'GoogleAuthException($reason)';
}

typedef GoogleCode = ({String code, String verifier});

const _verifierAlphabet =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';

String createCodeVerifier([Random? random]) {
  final source = random ?? Random.secure();
  return String.fromCharCodes(
    List.generate(
      64,
      (_) => _verifierAlphabet.codeUnitAt(
        source.nextInt(_verifierAlphabet.length),
      ),
    ),
  );
}

String codeChallengeFor(String verifier) => base64Url
    .encode(sha256.convert(ascii.encode(verifier)).bytes)
    .replaceAll('=', '');

String googleStartUrl(String baseUrl, String codeChallenge) {
  final uri = Uri.parse('$baseUrl${Endpoints.googleLogin}');
  return uri
      .replace(
        queryParameters: {
          'platform': 'mobile',
          'code_challenge': codeChallenge,
        },
      )
      .toString();
}

String? googleCodeFrom(String callbackUrl) {
  final uri = Uri.parse(callbackUrl);
  if (uri.scheme != googleCallbackScheme ||
      uri.host != googleCallbackHost ||
      (uri.path.isNotEmpty && uri.path != '/')) {
    throw const GoogleAuthException('oauth_failed');
  }
  final params = uri.queryParameters;
  final error = params['error'];
  if (error == 'access_denied') {
    return null;
  }
  if (error != null) {
    throw GoogleAuthException(error);
  }
  final code = params['code'];
  if (code == null || code.isEmpty) {
    throw const GoogleAuthException('oauth_failed');
  }
  return code;
}

Future<GoogleCode?> requestGoogleCode(AuthSheet sheet) async {
  final verifier = createCodeVerifier();
  final String result;
  try {
    result = await sheet(
      googleStartUrl(Env.apiBaseUrl, codeChallengeFor(verifier)),
      googleCallbackScheme,
    );
  } on PlatformException catch (error) {
    if (error.code == 'CANCELED') {
      return null;
    }
    rethrow;
  }
  final code = googleCodeFrom(result);
  return code == null ? null : (code: code, verifier: verifier);
}
