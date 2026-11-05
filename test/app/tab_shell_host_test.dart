import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/shared/layout/bottom_nav_item.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

import '../support/fake_analytics.dart';
import '../support/fake_responder_adapter.dart';
import '../support/test_app.dart';

StatefulShellBranch _branch(String path) => StatefulShellBranch(
  routes: [
    GoRoute(path: path, builder: (context, state) => Text('page $path')),
  ],
);

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(BottomNavItem, label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('only revisited tabs record a screen view', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final analytics = FakeAnalytics();
    final router = GoRouter(
      initialLocation: '/feed',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) => TabShellHost(
            location: state.uri,
            navigationShell: navigationShell,
          ),
          branches: [
            _branch('/feed'),
            _branch('/today'),
            _branch('/focus'),
            _branch('/you'),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    final overrides = await testOverrides(
      adapter: FakeResponderAdapter((_) => (401, <String, dynamic>{})),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...overrides,
          analyticsProvider.overrideWithValue(analytics),
        ],
        child: MaterialApp.router(
          theme: buildAppTheme(UiColors.light(), Brightness.light),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await _tapTab(tester, 'Today');
    expect(analytics.screens, isEmpty);

    await _tapTab(tester, 'Feed');
    expect(analytics.screens, ['/feed']);

    await _tapTab(tester, 'Today');
    expect(analytics.screens, ['/feed', '/today']);

    await _tapTab(tester, 'Focus');
    expect(analytics.screens, ['/feed', '/today']);
  });
}
