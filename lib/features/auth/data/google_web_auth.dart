import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/config/env.dart';

const googleCallbackScheme = 'upfler';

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
    _ => 'Google sign-in failed',
  };

  @override
  String toString() => 'GoogleAuthException($reason)';
}

String googleStartUrl(String baseUrl) {
  final uri = Uri.parse('$baseUrl${Endpoints.googleStart}');
  return uri.replace(queryParameters: {'platform': 'mobile'}).toString();
}

String? googleCodeFrom(String callbackUrl) {
  final params = Uri.parse(callbackUrl).queryParameters;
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

Future<String?> requestGoogleCode(AuthSheet sheet) async {
  final String result;
  try {
    result = await sheet(googleStartUrl(Env.apiBaseUrl), googleCallbackScheme);
  } on PlatformException catch (error) {
    if (error.code == 'CANCELED') {
      return null;
    }
    rethrow;
  }
  return googleCodeFrom(result);
}
