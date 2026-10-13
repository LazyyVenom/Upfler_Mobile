import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';

void main() {
  String? go(SessionStatus status, String location) =>
      sessionRedirect(status, Uri.parse(location));

  test('root goes home', () {
    expect(go(SessionStatus.signedIn, '/'), '/home');
  });

  test('restoring parks on the splash and remembers the target', () {
    expect(go(SessionStatus.restoring, '/tasks'), '/splash?from=%2Ftasks');
    expect(go(SessionStatus.restoring, '/splash'), isNull);
  });

  test('signed out users are sent to login with the target', () {
    expect(go(SessionStatus.signedOut, '/tasks'), '/login?from=%2Ftasks');
    expect(go(SessionStatus.signedOut, '/home'), '/login');
    expect(
      go(SessionStatus.signedOut, '/splash?from=%2Fpets'),
      '/login?from=%2Fpets',
    );
    expect(go(SessionStatus.signedOut, '/login'), isNull);
    expect(go(SessionStatus.signedOut, '/p/123'), isNull);
  });

  test('signed in users leave auth pages for the target or home', () {
    expect(go(SessionStatus.signedIn, '/login'), '/home');
    expect(go(SessionStatus.signedIn, '/login?from=%2Fpets'), '/pets');
    expect(go(SessionStatus.signedIn, '/splash?from=%2Ftimer'), '/timer');
    expect(go(SessionStatus.signedIn, '/tasks'), isNull);
  });
}
