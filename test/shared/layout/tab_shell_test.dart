import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/bottom_nav_item.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';

const _phone = Size(390, 844);

Widget _page(GoRouterState state) => Scaffold(
  appBar: UiAppBar(title: state.uri.path),
  body: Text('page ${state.uri.path}'),
);

GoRoute _child(String path) =>
    GoRoute(path: path, builder: (context, state) => _page(state));

StatefulShellBranch _branch(String root, List<String> children) =>
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: root,
          builder: (context, state) => _page(state),
          routes: [for (final c in children) _child(c)],
        ),
      ],
    );

GoRouter _router() => GoRouter(
  initialLocation: '/feed',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          UiTabShell(navigationShell: navigationShell),
      branches: [
        _branch('/feed', ['notifications', 'posts/:id']),
        _branch('/today', ['habits/:id']),
        _branch('/focus', ['habits/:id']),
        _branch('/you', ['settings']),
      ],
    ),
  ],
);

Future<GoRouter> _pump(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = _phone;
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

String _location(GoRouter router) => router.state.uri.toString();

Future<void> _push(WidgetTester tester, GoRouter router, String path) async {
  unawaited(router.push(path));
  await tester.pumpAndSettle();
}

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(BottomNavItem, label));
  await tester.pumpAndSettle();
}

void main() {
  final ui = UiColors.light();

  testWidgets('shows the four tabs and the centre create button', (
    tester,
  ) async {
    await _pump(tester);

    for (final label in ['Feed', 'Today', 'Focus', 'You']) {
      expect(find.widgetWithText(BottomNavItem, label), findsOneWidget);
    }
    expect(find.text('More'), findsNothing);
    expect(find.byKey(const Key('tab-create')), findsOneWidget);
    expect(find.bySemanticsLabel('Create'), findsOneWidget);

    await tester.tap(find.byKey(const Key('tab-create')));
    await tester.pumpAndSettle();
    expect(find.text('page /feed'), findsOneWidget);
  });

  testWidgets('the active tab uses the accent colour', (tester) async {
    final router = await _pump(tester);
    await _tapTab(tester, 'Focus');

    expect(_location(router), '/focus');
    Color? color(String label) =>
        tester.widget<Text>(find.text(label)).style?.color;
    expect(color('Focus'), ui.accent);
    expect(color('Feed'), ui.textMuted);
  });

  testWidgets('a pushed page pops back to the tab root', (tester) async {
    final router = await _pump(tester);
    await _push(tester, router, '/feed/notifications');

    expect(find.text('page /feed/notifications'), findsOneWidget);
    expect(find.bySemanticsLabel('Back'), findsOneWidget);
    expect(find.widgetWithText(BottomNavItem, 'Feed'), findsOneWidget);

    final context = tester.element(find.text('page /feed/notifications'));
    await Navigator.maybePop(context);
    await tester.pumpAndSettle();

    expect(_location(router), '/feed');
    expect(find.text('page /feed'), findsOneWidget);
  });

  testWidgets('system back on a pushed page pops within the tab', (
    tester,
  ) async {
    final router = await _pump(tester);
    await _tapTab(tester, 'Focus');
    await _push(tester, router, '/focus/habits/1');

    final handled = await router.routerDelegate.popRoute();
    await tester.pumpAndSettle();

    expect(handled, isTrue);
    expect(_location(router), '/focus');
  });

  testWidgets('switching tabs keeps each tab stack', (tester) async {
    final router = await _pump(tester);
    await _push(tester, router, '/feed/posts/7');
    await _tapTab(tester, 'Today');
    await _push(tester, router, '/today/habits/3');

    await _tapTab(tester, 'Feed');
    expect(_location(router), '/feed/posts/7');
    expect(find.text('page /feed/posts/7'), findsOneWidget);

    await _tapTab(tester, 'Today');
    expect(_location(router), '/today/habits/3');
  });

  testWidgets('re-tapping the active tab pops it to its root', (tester) async {
    final router = await _pump(tester);
    await _push(tester, router, '/feed/notifications');
    await _push(tester, router, '/feed/posts/7');

    await _tapTab(tester, 'Feed');

    expect(_location(router), '/feed');
    expect(find.text('page /feed'), findsOneWidget);
  });

  testWidgets('system back on a non-feed tab root switches to feed', (
    tester,
  ) async {
    final router = await _pump(tester);
    await _tapTab(tester, 'Focus');

    final handled = await router.routerDelegate.popRoute();
    await tester.pumpAndSettle();

    expect(handled, isTrue);
    expect(_location(router), '/feed');
  });

  testWidgets('system back on the feed root is left to the system', (
    tester,
  ) async {
    final router = await _pump(tester);

    final handled = await router.routerDelegate.popRoute();
    await tester.pumpAndSettle();

    expect(handled, isFalse);
    expect(_location(router), '/feed');
  });

  group('insets', () {
    Widget host({double bottomPadding = 0, double keyboard = 0}) {
      return MaterialApp(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            padding: EdgeInsets.only(bottom: bottomPadding),
            viewPadding: EdgeInsets.only(bottom: bottomPadding),
            viewInsets: EdgeInsets.only(bottom: keyboard),
          ),
          child: child!,
        ),
        home: UiTabScaffold(
          currentIndex: 0,
          onSelect: (_) {},
          onCreate: () {},
          child: const SizedBox.expand(key: Key('body')),
        ),
      );
    }

    void setSize(WidgetTester tester) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = _phone;
      addTearDown(tester.view.reset);
    }

    testWidgets('bottom safe area is applied once below the bar', (
      tester,
    ) async {
      setSize(tester);
      await tester.pumpWidget(host(bottomPadding: 34));

      final bar = tester.getRect(find.byType(BottomNavItem).first);
      expect(_phone.height - bar.bottom, 34);
      expect(tester.getRect(find.text('Feed')).bottom, lessThan(bar.bottom));
      final body = tester.getRect(find.byKey(const Key('body')));
      expect(body.bottom, _phone.height - 34 - 60);
      final bodyPadding = MediaQuery.of(
        tester.element(find.byKey(const Key('body'))),
      ).padding.bottom;
      expect(bodyPadding, 0);
    });

    testWidgets('the bar hides and the body ends at the keyboard top', (
      tester,
    ) async {
      setSize(tester);
      await tester.pumpWidget(host(bottomPadding: 34, keyboard: 300));

      expect(find.byType(BottomNavItem), findsNothing);
      expect(find.byKey(const Key('tab-create')), findsNothing);
      final body = tester.getRect(find.byKey(const Key('body')));
      expect(body.bottom, _phone.height - 300);
    });
  });
}
