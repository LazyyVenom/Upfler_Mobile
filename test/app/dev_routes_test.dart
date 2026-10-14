import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

void main() {
  test('ui kit route is registered only in debug builds', () {
    final routes = devRoutes();
    expect(routes.length, kDebugMode ? 1 : 0);
    if (kDebugMode) {
      expect((routes.single as GoRoute).path, '/dev/ui-kit');
    }
  });

  test('disabled builds register no dev routes', () {
    expect(devRoutes(enabled: false), isEmpty);
  });

  test('ui kit route still requires a signed in session', () {
    String? go(SessionStatus status) =>
        sessionRedirect(status, Uri.parse('/dev/ui-kit'));
    expect(go(SessionStatus.signedOut), '/login?from=%2Fdev%2Fui-kit');
    expect(go(SessionStatus.restoring), '/splash?from=%2Fdev%2Fui-kit');
    expect(go(SessionStatus.signedIn), isNull);
  });
}
