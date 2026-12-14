import 'package:flutter/foundation.dart';

const defaultPosthogKey = 'phc_v7Z9LqjgmfqeSzQrqzFoU2nW8aa2Rdaf958hHvGqzmxj';
const defaultPosthogHost = 'https://us.i.posthog.com';

String environmentFor(String appEnv, {required bool release}) {
  final explicit = appEnv.trim().toLowerCase();
  if (explicit.isNotEmpty) return explicit;
  return release ? 'production' : 'development';
}

class AnalyticsConfig {
  const AnalyticsConfig({
    required this.apiKey,
    required this.host,
    required this.environment,
  });

  factory AnalyticsConfig.fromEnvironment() {
    const appEnv = String.fromEnvironment('APP_ENV');
    const key = String.fromEnvironment(
      'POSTHOG_KEY',
      defaultValue: defaultPosthogKey,
    );
    const host = String.fromEnvironment(
      'POSTHOG_HOST',
      defaultValue: defaultPosthogHost,
    );
    return AnalyticsConfig(
      apiKey: key.trim(),
      host: host.trim().isEmpty ? defaultPosthogHost : host.trim(),
      environment: environmentFor(appEnv, release: kReleaseMode),
    );
  }

  final String apiKey;
  final String host;
  final String environment;

  bool get enabled => apiKey.isNotEmpty;
}
