import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/not_found_screen.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  testWidgets('shows the 404 copy and returns home when tapped', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/missing',
      routes: [
        GoRoute(path: '/missing', builder: (_, _) => const NotFoundScreen()),
        GoRoute(path: '/home', builder: (_, _) => const Text('home screen')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        routerConfig: router,
      ),
    );

    expect(find.text('404'), findsOneWidget);
    expect(find.text('Page Not Found'), findsOneWidget);
    expect(
      find.text("The page you're looking for doesn't exist or has been moved."),
      findsOneWidget,
    );

    await tester.tap(find.text('Return to Home'));
    await tester.pumpAndSettle();

    expect(find.text('home screen'), findsOneWidget);
  });
}
