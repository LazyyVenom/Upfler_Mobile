import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/session/user_scope.dart';

void main() {
  test('runs registered resets and clears focus keys', () async {
    SharedPreferences.setMockInitialValues({
      'upfler-focus-timer': '{}',
      'upfler-focus-stopwatch': '{}',
      'upfler-focus-pending': '[]',
      'theme': 'dark',
    });
    var calls = 0;
    registerUserScopedReset(() => calls++);

    await resetUserScopedState();

    expect(calls, greaterThanOrEqualTo(1));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('upfler-focus-timer'), isNull);
    expect(prefs.getString('upfler-focus-stopwatch'), isNull);
    expect(prefs.getString('upfler-focus-pending'), isNull);
    expect(prefs.getString('theme'), 'dark');
  });
}
