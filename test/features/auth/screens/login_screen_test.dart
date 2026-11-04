import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/features/auth/screens/signup_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

const _loginResponse = <String, dynamic>{
  'access_token': 'access',
  'refresh_token': 'refresh',
  'token_type': 'bearer',
};

Widget _app(Widget home) {
  return MaterialApp(
    theme: themeFor(Brightness.light, AccentId.indigo),
    home: UiToastHost(child: home),
  );
}

void _phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}

void main() {
  useAuthFonts();

  testWidgets('shows required field messages without calling the API', (
    tester,
  ) async {
    _phoneSize(tester);
    final adapter = FakeResponderAdapter.json(_loginResponse);
    final overrides = await testOverrides(adapter: adapter);
    await tester.pumpWidget(
      ProviderScope(overrides: overrides, child: _app(const LoginScreen())),
    );

    await tester.tap(find.text('Log In'));
    await tester.pump();

    expect(find.text('Username or email is required'), findsOneWidget);
    expect(adapter.requests, isEmpty);
  });

  testWidgets('posts identifier and password to the login endpoint', (
    tester,
  ) async {
    _phoneSize(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/auth/login') {
        return (200, _loginResponse);
      }
      return (500, <String, dynamic>{'detail': 'unused'});
    });
    final overrides = await testOverrides(adapter: adapter);
    await tester.pumpWidget(
      ProviderScope(overrides: overrides, child: _app(const LoginScreen())),
    );

    await tester.enterText(find.byType(TextField).at(0), 'alice');
    await tester.enterText(find.byType(TextField).at(1), 'Abcdefg1');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    final login = adapter.requests.firstWhere((r) => r.path == '/auth/login');
    expect(login.method, 'POST');
    expect(login.data, {'identifier': 'alice', 'password': 'Abcdefg1'});
  });

  testWidgets('shows the API error in a toast on 401', (tester) async {
    _phoneSize(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/auth/login') {
        return (401, <String, dynamic>{'detail': 'Incorrect credentials'});
      }
      return (500, <String, dynamic>{'detail': 'unused'});
    });
    final overrides = await testOverrides(adapter: adapter);
    await tester.pumpWidget(
      ProviderScope(overrides: overrides, child: _app(const LoginScreen())),
    );

    await tester.enterText(find.byType(TextField).at(0), 'alice');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect credentials'), findsNWidgets(2));
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shows the not configured toast for Google without a client id', (
    tester,
  ) async {
    _phoneSize(tester);
    final adapter = FakeResponderAdapter.json(_loginResponse);
    final overrides = await testOverrides(adapter: adapter);
    await tester.pumpWidget(
      ProviderScope(overrides: overrides, child: _app(const LoginScreen())),
    );

    await tester.tap(find.text('Log In with Google'));
    await tester.pump();

    expect(find.text('Google sign-in is not configured'), findsOneWidget);
    expect(adapter.requests, isEmpty);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('sign up link keeps the from parameter', (tester) async {
    _phoneSize(tester);
    final overrides = await testOverrides(
      adapter: FakeResponderAdapter.json(_loginResponse),
    );
    final router = GoRouter(
      initialLocation: '/login?from=%2Ftasks',
      routes: authRoutes,
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
        child: MaterialApp.router(
          theme: themeFor(Brightness.light, AccentId.indigo),
          routerConfig: router,
          builder: (context, child) => UiToastHost(child: child!),
        ),
      ),
    );

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(router.state.uri.toString(), '/signup?from=%2Ftasks');
    expect(find.byType(SignupScreen), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
  });
}
