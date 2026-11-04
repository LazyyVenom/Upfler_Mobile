import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/auth/screens/login_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';
import '../auth_fonts.dart';

Future<GoRouter> _pumpSignup(WidgetTester tester, {String? from}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final adapter = FakeResponderAdapter.json(const <String, dynamic>{});
  final overrides = await testOverrides(adapter: adapter);
  final router = GoRouter(
    initialLocation: authSwitchPath(signupPath, from),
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
  return router;
}

void main() {
  useAuthFonts();

  testWidgets('offers only Google sign up', (tester) async {
    await _pumpSignup(tester);

    expect(find.text('Create your account'), findsOneWidget);
    expect(
      find.text('Join the community and start building daily habits'),
      findsOneWidget,
    );
    expect(find.text('Sign Up with Google'), findsOneWidget);
    expect(find.text('Already have an account? '), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('OR'), findsNothing);
    expect(find.text('Continue'), findsNothing);
  });

  testWidgets('log in link keeps the from parameter', (tester) async {
    final router = await _pumpSignup(tester, from: '/tasks');

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(router.state.uri.toString(), '/login?from=%2Ftasks');
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
