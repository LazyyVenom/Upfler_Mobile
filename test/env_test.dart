import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';

void main() {
  test('apiBaseUrl is a non-empty http url', () {
    expect(Env.apiBaseUrl, isNotEmpty);
    expect(Env.apiBaseUrl, startsWith('http'));
  });
}
