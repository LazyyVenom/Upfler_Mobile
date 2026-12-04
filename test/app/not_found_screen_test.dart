import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/not_found_screen.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  testWidgets('shows the lost owl and returns home when tapped', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/missing',
      routes: [
        GoRoute(path: '/missing', builder: (_, _) => const NotFoundScreen()),
        GoRoute(path: '/feed', builder: (_, _) => const Text('home screen')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        routerConfig: router,
      ),
    );

    expect(find.byKey(const ValueKey('failure-view-notFound')), findsOneWidget);
    expect(find.text('This page wandered off'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);

    await tester.tap(find.text('Go home'));
    await tester.pumpAndSettle();

    expect(find.text('home screen'), findsOneWidget);
  });

  testWidgets('an unknown route in the router shows the not found view', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/nowhere/at/all',
      errorBuilder: (_, state) => NotFoundScreen(error: state.error),
      routes: [
        GoRoute(path: '/feed', builder: (_, _) => const Text('home screen')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        routerConfig: router,
      ),
    );

    expect(find.text('This page wandered off'), findsOneWidget);
  });
}
