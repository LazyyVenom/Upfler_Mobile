import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';

const _dartDefineBaseUrl = String.fromEnvironment('API_BASE_URL');

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('android defaults to the emulator host loopback', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(Env.apiBaseUrl, 'http://10.0.2.2:8000');
  }, skip: _dartDefineBaseUrl.isNotEmpty);

  test('other platforms default to localhost', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(Env.apiBaseUrl, 'http://localhost:8000');
  }, skip: _dartDefineBaseUrl.isNotEmpty);
}
