import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/bottom_nav_item.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Widget _app({
  String location = '/home',
  ValueChanged<String>? onNavigate,
  int unreadCount = 0,
  Widget? profile,
}) {
  return MaterialApp(
    theme: buildAppTheme(UiColors.light(), Brightness.light),
    home: Scaffold(
      body: AppShell(
        location: location,
        onNavigate: onNavigate ?? (_) {},
        unreadCount: unreadCount,
        profile: profile,
        child: const Text('screen'),
      ),
    ),
  );
}

void _setSize(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
}

Color? _labelColor(WidgetTester tester, String label) {
  return tester.widget<Text>(find.text(label)).style?.color;
}

void main() {
  final ui = UiColors.light();
  const phone = Size(390, 844);
  const tablet = Size(1024, 768);

  group('phone', () {
    testWidgets('shows five primary tabs and More', (tester) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app());

      for (final label in ['Home', 'Habits', 'Tasks', 'Timer', 'You', 'More']) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text('Notifications'), findsNothing);
      expect(find.text('screen'), findsOneWidget);
    });

    testWidgets('tapping a tab calls onNavigate with its path', (tester) async {
      _setSize(tester, phone);
      final paths = <String>[];
      await tester.pumpWidget(_app(onNavigate: paths.add));

      await tester.tap(find.text('Tasks'));
      await tester.pump();

      expect(paths, ['/tasks']);
    });

    testWidgets('More opens a sheet listing the other destinations', (
      tester,
    ) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app());

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();

      for (final label in [
        'Notifications',
        'Saved',
        'Progress',
        'Learnings',
        'Pets',
        'Treasures',
      ]) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('picking a sheet item navigates and closes the sheet', (
      tester,
    ) async {
      _setSize(tester, phone);
      final paths = <String>[];
      await tester.pumpWidget(_app(onNavigate: paths.add));

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();

      expect(paths, ['/saved']);
      expect(find.text('Learnings'), findsNothing);
    });

    testWidgets('unread count shows on Notifications in the sheet', (
      tester,
    ) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app(unreadCount: 5));

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();

      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('unread count caps at 99+', (tester) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app(unreadCount: 150));

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();

      expect(find.text('99+'), findsOneWidget);
      expect(find.text('150'), findsNothing);
    });

    testWidgets('zero unread count shows no badge', (tester) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app());

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();

      expect(find.text('0'), findsNothing);
    });

    testWidgets('active tab uses accent color, inactive uses muted', (
      tester,
    ) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app(location: '/tasks'));

      expect(_labelColor(tester, 'Tasks'), ui.accent);
      expect(_labelColor(tester, 'Home'), ui.textMuted);
    });

    testWidgets('sub-route activates its tab', (tester) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app(location: '/habits/42'));

      expect(_labelColor(tester, 'Habits'), ui.accent);
    });

    testWidgets('More is active when a sheet destination is the location', (
      tester,
    ) async {
      _setSize(tester, phone);
      await tester.pumpWidget(_app(location: '/saved'));

      expect(_labelColor(tester, 'More'), ui.accent);
    });
  });

  group('tablet', () {
    testWidgets('shows the sidebar with every destination', (tester) async {
      _setSize(tester, tablet);
      await tester.pumpWidget(_app(profile: const Text('profile-slot')));

      expect(find.text('Upfler'), findsOneWidget);
      for (final label in [
        'Home',
        'Your Habits',
        'Tasks',
        'Notifications',
        'Saved',
        'Progress',
        'Timer',
        'Learnings',
        'Pets',
        'Treasures',
        'You',
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text('More'), findsNothing);
      expect(find.text('profile-slot'), findsOneWidget);
      expect(find.text('screen'), findsOneWidget);
    });

    testWidgets('sidebar shows unread count and caps at 99+', (tester) async {
      _setSize(tester, tablet);
      await tester.pumpWidget(_app(unreadCount: 150));

      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets('tapping a sidebar item calls onNavigate', (tester) async {
      _setSize(tester, tablet);
      final paths = <String>[];
      await tester.pumpWidget(_app(onNavigate: paths.add));

      await tester.tap(find.text('Pets'));
      await tester.pump();

      expect(paths, ['/pets']);
    });

    testWidgets('active sidebar item uses accent background', (tester) async {
      _setSize(tester, tablet);
      await tester.pumpWidget(_app(location: '/treasures'));

      final container = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('Treasures'),
              matching: find.byType(Container),
            )
            .first,
      );
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, ui.accent);
      expect(_labelColor(tester, 'Treasures'), ui.accentContrast);
    });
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
        home: AppShell(
          location: '/home',
          onNavigate: (_) {},
          child: const SizedBox.expand(key: Key('body')),
        ),
      );
    }

    testWidgets('bottom safe area is applied once below the nav', (
      tester,
    ) async {
      _setSize(tester, phone);
      await tester.pumpWidget(host(bottomPadding: 34));

      final bar = tester.getRect(find.byType(BottomNavItem).first);
      expect(phone.height - bar.bottom, 34);
      expect(tester.getRect(find.text('Home')).bottom, lessThan(bar.bottom));
      final body = tester.getRect(find.byKey(const Key('body')));
      expect(body.bottom, phone.height - 34 - 60);
      final bodyPadding = MediaQuery.of(
        tester.element(find.byKey(const Key('body'))),
      ).padding.bottom;
      expect(bodyPadding, 0);
    });

    testWidgets('body ends at the keyboard top with no gap', (tester) async {
      _setSize(tester, phone);
      await tester.pumpWidget(host(bottomPadding: 34, keyboard: 300));

      expect(find.byType(BottomNavItem), findsNothing);
      final body = tester.getRect(find.byKey(const Key('body')));
      expect(body.bottom, phone.height - 300);
    });
  });
}
