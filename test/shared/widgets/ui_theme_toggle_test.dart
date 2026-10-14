import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_theme_toggle.dart';

import 'widget_test_host.dart';

Widget _host(
  SharedPreferences prefs, {
  Brightness brightness = Brightness.light,
}) {
  return ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: widgetTestHost(const UiThemeToggle(), brightness: brightness),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final brightness in Brightness.values) {
    testWidgets('toggle builds in $brightness with a 32px target', (
      tester,
    ) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(_host(prefs, brightness: brightness));
      expect(find.byType(FaIcon), findsOneWidget);
      expect(tester.widget<FaIcon>(find.byType(FaIcon)).size, 16);
      final target = tester.getSize(find.byType(UiThemeToggle));
      expect(target.width, greaterThanOrEqualTo(32));
      expect(target.height, greaterThanOrEqualTo(32));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('dark mode offers light mode and tapping switches and saves', (
    tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_host(prefs));
    expect(find.bySemanticsLabel('Switch to light mode'), findsOneWidget);

    await tester.tap(find.byType(UiThemeToggle));
    await tester.pump();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(UiThemeToggle)),
    );
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
    expect(prefs.getString('theme'), 'light');
    expect(find.bySemanticsLabel('Switch to dark mode'), findsOneWidget);
  });

  testWidgets('light mode toggles back to dark', (tester) async {
    SharedPreferences.setMockInitialValues({'theme': 'light'});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_host(prefs));
    expect(find.bySemanticsLabel('Switch to dark mode'), findsOneWidget);

    await tester.tap(find.byType(UiThemeToggle));
    await tester.pump();
    expect(prefs.getString('theme'), 'dark');
    expect(find.bySemanticsLabel('Switch to light mode'), findsOneWidget);
  });
}
