import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';

const _dartDefineBaseUrl = String.fromEnvironment('API_BASE_URL');

void main() {
  test('defaults to the production API', () {
    expect(Env.apiBaseUrl, 'https://api.upfler.com');
  }, skip: _dartDefineBaseUrl.isNotEmpty);

  test('release builds reject a non-https API URL', () {
    expect(
      () => checkApiBaseUrl('http://localhost:8000', release: true),
      throwsStateError,
    );
    expect(
      () => checkApiBaseUrl('upfler.totest.fyi', release: true),
      throwsStateError,
    );
  });

  test('release builds accept an https API URL', () {
    checkApiBaseUrl('https://api.upfler.com', release: true);
  });

  test('debug builds allow a local http API URL', () {
    checkApiBaseUrl('http://localhost:8000', release: false);
  });
}
