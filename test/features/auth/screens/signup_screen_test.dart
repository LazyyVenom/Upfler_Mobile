import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/auth/screens/signup_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

const _tokens = <String, dynamic>{
  'access_token': 'access',
  'refresh_token': 'refresh',
  'token_type': 'bearer',
};

FakeResponderAdapter _adapter({
  int availabilityStatus = 200,
  bool available = true,
  int registerStatus = 201,
}) {
  return FakeResponderAdapter((options) {
    switch (options.path) {
      case '/users/username-available':
        if (availabilityStatus != 200) {
          return (availabilityStatus, <String, dynamic>{'detail': 'down'});
        }
        return (200, <String, dynamic>{'available': available});
      case '/auth/register':
        return (registerStatus, _tokens);
      case '/users/me':
        return (500, <String, dynamic>{'detail': 'unused'});
    }
    return (404, <String, dynamic>{'detail': 'unexpected'});
  });
}

Widget _app(Widget home) {
  return MaterialApp(
    theme: themeFor(Brightness.light, AccentId.indigo),
    home: UiToastHost(child: home),
  );
}

Future<void> _pumpSignup(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  String? initialUsername,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: _app(SignupScreen(initialUsername: initialUsername)),
    ),
  );
}

Future<void> _fillStepOne(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).at(0), 'alice@example.com');
  await tester.enterText(find.byType(TextField).at(1), 'Abcdefg1');
  await tester.enterText(find.byType(TextField).at(2), 'Abcdefg1');
  await tester.tap(find.text('Continue'));
  await tester.pump();
}

void main() {
  useAuthFonts();

  testWidgets('step one reports required fields without calling the API', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pumpSignup(tester, adapter: adapter);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
    expect(find.text('Step 1: Account Credentials'), findsOneWidget);
    expect(adapter.requests, isEmpty);
  });

  testWidgets('step one flags mismatched passwords', (tester) async {
    await _pumpSignup(tester, adapter: _adapter());

    await tester.enterText(find.byType(TextField).at(0), 'alice@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'Abcdefg1');
    await tester.enterText(find.byType(TextField).at(2), 'Abcdefg2');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(find.text('Step 1: Account Credentials'), findsOneWidget);
  });

  testWidgets('step two shows availability as available after debounce', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pumpSignup(tester, adapter: adapter, initialUsername: 'alice');
    await _fillStepOne(tester);

    expect(find.text('Step 2: Profile & Identity'), findsOneWidget);
    expect(find.text('Available'), findsNothing);
    expect(adapter.requests, isEmpty);

    await tester.pump(const Duration(milliseconds: 100));
    expect(adapter.requests, isEmpty);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Available'), findsOneWidget);
    expect(adapter.requests.single.path, '/users/username-available');
    expect(adapter.requests.single.queryParameters, {'username': 'alice'});
  });

  testWidgets('taken usernames block registration', (tester) async {
    final adapter = _adapter(available: false);
    await _pumpSignup(tester, adapter: adapter, initialUsername: 'alice');
    await _fillStepOne(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Username is taken'), findsOneWidget);
    expect(find.text('Available'), findsNothing);

    await tester.enterText(find.byType(TextField).at(1), 'Ada');
    await tester.enterText(find.byType(TextField).at(2), 'Lovelace');
    await tester.tap(find.text('Complete Registration'));
    await tester.pumpAndSettle();

    expect(adapter.requests.where((r) => r.path == '/auth/register'), isEmpty);
  });

  testWidgets('a failed availability lookup shows neither state', (
    tester,
  ) async {
    await _pumpSignup(
      tester,
      adapter: _adapter(availabilityStatus: 500),
      initialUsername: 'alice',
    );
    await _fillStepOne(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Available'), findsNothing);
    expect(find.text('Username is taken'), findsNothing);
  });

  testWidgets('registers with the website body and endpoint', (tester) async {
    final adapter = _adapter();
    await _pumpSignup(tester, adapter: adapter, initialUsername: 'Alice');
    await _fillStepOne(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(1), ' Ada ');
    await tester.enterText(find.byType(TextField).at(2), 'Lovelace');
    await tester.tap(find.text('Complete Registration'));
    await tester.pumpAndSettle();

    final register = adapter.requests.firstWhere(
      (r) => r.path == '/auth/register',
    );
    expect(register.method, 'POST');
    expect(register.data, {
      'email': 'alice@example.com',
      'username': 'alice',
      'first_name': 'Ada',
      'last_name': 'Lovelace',
      'password': 'Abcdefg1',
    });
  });

  testWidgets('shows the API error in a toast when registration fails', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      switch (options.path) {
        case '/users/username-available':
          return (200, <String, dynamic>{'available': true});
        case '/auth/register':
          return (409, <String, dynamic>{'detail': 'Email already in use'});
      }
      return (500, <String, dynamic>{'detail': 'unused'});
    });
    await _pumpSignup(tester, adapter: adapter, initialUsername: 'alice');
    await _fillStepOne(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), 'Ada');
    await tester.enterText(find.byType(TextField).at(2), 'Lovelace');
    await tester.tap(find.text('Complete Registration'));
    await tester.pumpAndSettle();

    expect(find.text('Email already in use'), findsNWidgets(2));
    await tester.pump(const Duration(seconds: 3));
  });
}
