import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

final _feedKey = GlobalKey();
final _youKey = GlobalKey();

GoRouter _router() => GoRouter(
  initialLocation: '/feed',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => UiTabShell(navigationShell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/feed',
              builder: (context, state) => SizedBox(key: _feedKey),
              routes: [
                GoRoute(
                  path: 'posts/:id',
                  builder: (context, state) => const SizedBox(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/today',
              builder: (context, state) =>
                  Text('today ${state.uri.queryParameters['tab']}'),
              routes: [
                GoRoute(
                  path: 'habits/:id',
                  builder: (context, state) => const Text('habit page'),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/focus',
              builder: (context, state) => const SizedBox(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/you',
              builder: (context, state) => SizedBox(key: _youKey),
            ),
          ],
        ),
      ],
    ),
  ],
);

Future<GoRouter> _pump(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  final router = _router();
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: buildAppTheme(UiColors.light(), Brightness.light),
      routerConfig: router,
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('tabPath follows the route of the widget, not the visible tab', (
    tester,
  ) async {
    final router = await _pump(tester);
    router.go('/you');
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/you');
    expect(
      tabPath(
        tester.element(find.byKey(_feedKey, skipOffstage: false)),
        'posts/9',
      ),
      '/feed/posts/9',
    );
    expect(
      tabPath(tester.element(find.byKey(_youKey)), 'users/ada'),
      '/you/users/ada',
    );
  });

  testWidgets('re-tapping Today keeps the selected tab', (tester) async {
    final router = await _pump(tester);
    router.go('/today?tab=tasks');
    await tester.pumpAndSettle();
    unawaited(router.push('/today/habits/1'));
    await tester.pumpAndSettle();
    expect(find.text('habit page'), findsOneWidget);

    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();

    expect(router.state.uri.toString(), '/today?tab=tasks');
    expect(find.text('today tasks'), findsOneWidget);
  });
}
