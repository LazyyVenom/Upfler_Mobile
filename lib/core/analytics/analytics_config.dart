const defaultPosthogKey = 'phc_v7Z9LqjgmfqeSzQrqzFoU2nW8aa2Rdaf958hHvGqzmxj';
const defaultPosthogHost = 'https://us.i.posthog.com';

const _testHosts = {'upfler.totest.fyi'};
const _productionDomain = 'upfler.com';

String environmentFor(String apiBaseUrl) {
  final uri = Uri.tryParse(apiBaseUrl);
  final host = uri?.host.toLowerCase() ?? '';
  if (_testHosts.contains(host)) return 'test';
  if (uri?.scheme == 'https' &&
      (host == _productionDomain || host.endsWith('.$_productionDomain'))) {
    return 'production';
  }
  return 'development';
}

class AnalyticsConfig {
  const AnalyticsConfig({
    required this.apiKey,
    required this.host,
    required this.environment,
  });

  factory AnalyticsConfig.fromEnvironment(String apiBaseUrl) {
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
      environment: environmentFor(apiBaseUrl),
    );
  }

  final String apiKey;
  final String host;
  final String environment;

  bool get enabled => apiKey.isNotEmpty;
}
