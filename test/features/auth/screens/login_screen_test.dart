import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/data/google_web_auth.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/widgets/upfler_logo.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/in_memory_token_storage.dart';
import '../../../support/settle.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

const _tokenResponse = <String, dynamic>{
  'access_token': 'access',
  'refresh_token': 'refresh',
  'token_type': 'bearer',
};

const _me = <String, dynamic>{
  'email': 'demo@upfler.test',
  'username': 'demo',
  'first_name': 'Demo',
  'xp_points': 0,
  'timezone': 'UTC',
};

void _phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}

Future<void> _pumpLogin(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required AuthSheet sheet,
  InMemoryTokenStorage? storage,
  Analytics? analytics,
}) async {
  _phoneSize(tester);
  final overrides = await testOverrides(adapter: adapter, storage: storage);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        authSheetProvider.overrideWithValue(sheet),
        if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const UiToastHost(child: LoginScreen()),
      ),
    ),
  );
}

void main() {
  useAuthFonts();

  testWidgets('shows the logo and Google, without Apple off iOS', (
    tester,
  ) async {
    await _pumpLogin(
      tester,
      adapter: FakeResponderAdapter.json(_tokenResponse),
      sheet: (url, scheme) async => 'upfler://auth?code=c',
    );

    expect(find.text('Welcome to Upfler'), findsOneWidget);
    expect(
      find.text('Join the community and start building daily habits'),
      findsOneWidget,
    );
    expect(find.byType(UpflerLogo), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsNothing);
    expect(find.byType(UiButton), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('OR'), findsNothing);
    expect(find.text('Sign up'), findsNothing);
    expect(find.text('Log in'), findsNothing);
  });

  testWidgets('exchanges the returned code and stores the session', (
    tester,
  ) async {
    final storage = InMemoryTokenStorage();
    final opened = <String>[];
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/auth/google/exchange') {
        return (200, _tokenResponse);
      }
      return (200, _me);
    });
    await _pumpLogin(
      tester,
      adapter: adapter,
      storage: storage,
      sheet: (url, scheme) async {
        opened.add('$url $scheme');
        return 'upfler://auth?code=one-time';
      },
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(opened, hasLength(1));
    expect(opened.single, contains('/auth/google/login?platform=mobile'));
    expect(opened.single, contains('&code_challenge='));
    expect(opened.single, endsWith(' upfler'));
    final exchange = adapter.requests.firstWhere(
      (r) => r.path == '/auth/google/exchange',
    );
    expect(exchange.method, 'POST');
    final body = exchange.data! as Map;
    expect(body['code'], 'one-time');
    expect(body['code_verifier'], hasLength(64));
    expect(await storage.readAccess(), 'access');
    expect(await storage.readRefresh(), 'refresh');
  });

  testWidgets('password sign in posts credentials and stores the session', (
    tester,
  ) async {
    final storage = InMemoryTokenStorage();
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/auth/login') {
        return (200, _tokenResponse);
      }
      return (200, _me);
    });
    await _pumpLogin(
      tester,
      adapter: adapter,
      storage: storage,
      analytics: analytics,
      sheet: (url, scheme) async => fail('Google should not open'),
    );

    await tester.tap(find.text('Sign in with password'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.first, '  demo@upfler.test ');
    await tester.enterText(fields.last, 'demo-pass');
    await tester.pump();
    await tester.tap(find.widgetWithText(UiButton, 'Sign in'));
    await tester.pumpAndSettle();

    final login = adapter.requests.firstWhere((r) => r.path == '/auth/login');
    expect(login.method, 'POST');
    expect(login.data, {
      'identifier': 'demo@upfler.test',
      'password': 'demo-pass',
    });
    expect(await storage.readAccess(), 'access');
    expect(await storage.readRefresh(), 'refresh');
    expect(find.byType(TextField), findsNothing);
    final event = analytics.events.singleWhere(
      (e) => e.name == 'user_logged_in',
    );
    expect(event.properties, {'method': 'password'});
  });

  testWidgets('password sign in failure after dismissing shows a toast', (
    tester,
  ) async {
    final storage = InMemoryTokenStorage();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      await gate.future;
      return (401, <String, dynamic>{'detail': 'Invalid credentials'});
    });
    await _pumpLogin(
      tester,
      adapter: adapter,
      storage: storage,
      sheet: (url, scheme) async => fail('Google should not open'),
    );

    await tester.tap(find.text('Sign in with password'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'demo');
    await tester.enterText(find.byType(TextField).last, 'wrong');
    await tester.pump();
    await tester.tap(find.widgetWithText(UiButton, 'Sign in'));
    await tester.pump();
    await tester.tapAt(const Offset(195, 20));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    gate.complete();
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials'), findsOneWidget);
    expect(await storage.readAccess(), isNull);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('password sign in shows the API error and stays open', (
    tester,
  ) async {
    final storage = InMemoryTokenStorage();
    final adapter = FakeResponderAdapter(
      (options) => (401, <String, dynamic>{'detail': 'Invalid credentials'}),
    );
    await _pumpLogin(
      tester,
      adapter: adapter,
      storage: storage,
      sheet: (url, scheme) async => fail('Google should not open'),
    );

    await tester.tap(find.text('Sign in with password'));
    await tester.pumpAndSettle();
    final signIn = find.widgetWithText(UiButton, 'Sign in');
    expect(tester.widget<UiButton>(signIn).onPressed, isNull);
    await tester.enterText(find.byType(TextField).first, 'demo');
    await tester.enterText(find.byType(TextField).last, 'wrong');
    await tester.pump();
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(await storage.readAccess(), isNull);
  });

  testWidgets('shows a toast when the backend returns an error', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter.json(_tokenResponse);
    await _pumpLogin(
      tester,
      adapter: adapter,
      sheet: (url, scheme) async => 'upfler://auth?error=email_not_verified',
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(find.text('Your Google email is not verified'), findsOneWidget);
    expect(adapter.requests, isEmpty);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shows the API error when the code exchange is rejected', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (options) =>
          (401, <String, dynamic>{'detail': 'Invalid or expired code'}),
    );
    await _pumpLogin(
      tester,
      adapter: adapter,
      sheet: (url, scheme) async => 'upfler://auth?code=stale',
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid or expired code'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shows the email collision message from the exchange', (
    tester,
  ) async {
    const detail =
        'An account with this email exists. Log in with your password.';
    final adapter = FakeResponderAdapter(
      (options) => (409, <String, dynamic>{'detail': detail}),
    );
    await _pumpLogin(
      tester,
      adapter: adapter,
      sheet: (url, scheme) async => 'upfler://auth?code=c',
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(find.text(detail), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('shows a rate limit message when sign in is throttled', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (options) => (429, <String, dynamic>{'detail': 'Too many requests'}),
    );
    await _pumpLogin(
      tester,
      adapter: adapter,
      sheet: (url, scheme) async => 'upfler://auth?code=c',
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(find.text('Too many attempts, try again shortly'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('cancelling the sheet stops loading without an error', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter.json(_tokenResponse);
    await _pumpLogin(
      tester,
      adapter: adapter,
      sheet: (url, scheme) async => throw PlatformException(code: 'CANCELED'),
    );

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    expect(adapter.requests, isEmpty);
    expect(find.text('Google sign-in failed'), findsNothing);
    final button = tester.widget<UiButton>(
      find.widgetWithText(UiButton, 'Continue with Google'),
    );
    expect(button.loading, isFalse);
    expect(button.onPressed, isNotNull);
  });

  testWidgets('the sign up route redirects to login keeping from', (
    tester,
  ) async {
    _phoneSize(tester);
    final overrides = await testOverrides(
      adapter: FakeResponderAdapter.json(_tokenResponse),
    );
    final router = GoRouter(
      initialLocation: '/signup?from=%2Ftasks',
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
    await tester.pumpAndSettle();

    expect(router.state.uri.toString(), '/login?from=%2Ftasks');
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('a session that expired shows a friendly notice', (tester) async {
    await _pumpLogin(
      tester,
      adapter: FakeResponderAdapter((_) => (401, {'detail': 'expired'})),
      sheet: (url, scheme) async => 'upfler://auth?code=c',
      storage: InMemoryTokenStorage(access: 'old', refresh: 'old'),
    );
    await settleWidgets(tester);

    expect(
      find.byKey(const ValueKey('failure-notice-sessionExpired')),
      findsOneWidget,
    );
    expect(find.text('Your session took a nap'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Dismiss'));
    await tester.pump();
    expect(find.text('Your session took a nap'), findsNothing);
    expect(find.text('Continue with Google'), findsOneWidget);
  });

  testWidgets('a fresh sign in shows no session notice', (tester) async {
    await _pumpLogin(
      tester,
      adapter: FakeResponderAdapter.json(_tokenResponse),
      sheet: (url, scheme) async => 'upfler://auth?code=c',
    );
    await settleWidgets(tester);

    expect(find.text('Your session took a nap'), findsNothing);
  });
}
