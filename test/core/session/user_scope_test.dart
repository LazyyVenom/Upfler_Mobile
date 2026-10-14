import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/session/user_scope.dart';

void main() {
  test(
    'clears focus timer and stopwatch but keeps per-user pending queues',
    () async {
      SharedPreferences.setMockInitialValues({
        'upfler-focus-timer': '{}',
        'upfler-focus-stopwatch': '{}',
        'upfler-focus-pending:demo': '[]',
        'theme': 'dark',
      });

      await resetUserScopedState();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('upfler-focus-timer'), isNull);
      expect(prefs.getString('upfler-focus-stopwatch'), isNull);
      expect(prefs.getString('upfler-focus-pending:demo'), '[]');
      expect(prefs.getString('theme'), 'dark');
    },
  );
}
