import 'package:flutter/foundation.dart';

final class Env {
  static const shareOrigin = 'https://upfler.com';
  static const productionApiBaseUrl = 'https://api.upfler.com';

  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: productionApiBaseUrl,
  );

  static void ensureSecureApiBaseUrl() =>
      checkApiBaseUrl(apiBaseUrl, release: kReleaseMode);
}

void checkApiBaseUrl(String url, {required bool release}) {
  if (release && !url.startsWith('https://')) {
    throw StateError('API_BASE_URL must use https in release builds');
  }
}
