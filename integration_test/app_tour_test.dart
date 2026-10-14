import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/app/app.dart';
import 'package:upfler_mobile/app/bootstrap.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

const _username = String.fromEnvironment('TOUR_USER', defaultValue: 'demo');
const _password = String.fromEnvironment(
  'TOUR_PASSWORD',
  defaultValue: 'demo12345',
);

const _pages = [
  '/home',
  '/habits',
  '/tasks',
  '/timer',
  '/you',
  '/notifications',
  '/saved',
  '/progress',
  '/learnings',
  '/pets',
  '/treasures',
  '/u/$_username',
  '/u/$_username/followers',
  '/u/$_username/following',
];

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('signs in and renders every screen against the live API', (
    tester,
  ) async {
    initTimeZones();
    const storage = SecureTokenStorage();
    await storage.clear();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: appOverrides(prefs));
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const UpflerApp()),
    );
    await _settle(tester);
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await binding.takeScreenshot('00_login');

    final fields = find.byType(EditableText);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.at(0), _username);
    await tester.enterText(fields.at(1), _password);
    await tester.tap(find.text('Log In').last);
    await _settle(tester);

    expect(container.read(sessionProvider).isSignedIn, isTrue);
    expect(container.read(currentUsernameProvider), _username);

    final router = container.read(routerProvider);
    final errors = <String>[];
    for (final (index, path) in _pages.indexed) {
      router.go(path);
      await _settle(tester);
      final exception = tester.takeException();
      if (exception != null) {
        errors.add('$path: $exception');
      }
      expect(router.routerDelegate.currentConfiguration.uri.path, path);
      final name =
          '${(index + 1).toString().padLeft(2, '0')}_${path.replaceAll('/', '_')}';
      await binding.takeScreenshot(name);
    }
    expect(errors, isEmpty);
    expect(find.text('Page Not Found'), findsNothing);
  });
}
