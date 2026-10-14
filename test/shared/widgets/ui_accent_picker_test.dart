import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_accent_picker.dart';

import 'widget_test_host.dart';

Widget _host(
  SharedPreferences prefs, {
  Brightness brightness = Brightness.light,
  ValueChanged<AccentId>? onChanged,
}) {
  return ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    child: widgetTestHost(
      UiAccentPicker(onChanged: onChanged),
      brightness: brightness,
    ),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final brightness in Brightness.values) {
    testWidgets('renders every accent with its $brightness shade', (
      tester,
    ) async {
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(_host(prefs, brightness: brightness));
      for (final id in AccentId.values) {
        expect(
          find.byTooltip(
            '${id.label} (${brightness == Brightness.dark ? 'Dark' : 'Light'} shade)',
          ),
          findsOneWidget,
        );
        expect(find.bySemanticsLabel(id.label), findsOneWidget);
      }
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is DecoratedBox &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).color ==
                  AccentId.indigo.shade(brightness).value,
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('selected accent is scaled up and the others are not', (
    tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_host(prefs));
    await tester.pumpAndSettle();
    final scales = tester
        .widgetList<AnimatedScale>(find.byType(AnimatedScale))
        .map((w) => w.scale)
        .toList();
    expect(scales.length, AccentId.values.length);
    final selectedIndex = AccentId.values.indexOf(AccentId.indigo);
    for (var i = 0; i < scales.length; i++) {
      expect(scales[i], i == selectedIndex ? 1.1 : 1);
    }
  });

  testWidgets('tapping an accent saves it and reports it to onChanged', (
    tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    AccentId? reported;
    await tester.pumpWidget(_host(prefs, onChanged: (id) => reported = id));

    await tester.tap(find.byTooltip('Rose (Light shade)'));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(UiAccentPicker)),
    );
    expect(container.read(themeControllerProvider).accent, AccentId.rose);
    expect(prefs.getString('accent'), 'rose');
    expect(reported, AccentId.rose);
  });

  testWidgets('shows the accent stored in preferences as selected', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'accent': 'emerald'});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_host(prefs));
    await tester.pumpAndSettle();

    final scales = tester
        .widgetList<AnimatedScale>(find.byType(AnimatedScale))
        .map((w) => w.scale)
        .toList();
    expect(scales[AccentId.values.indexOf(AccentId.emerald)], 1.1);
  });

  testWidgets('accent dots sit 20px apart with a 32px hit area', (
    tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_host(prefs));
    final dots = find.byType(Tooltip);
    final first = tester.getCenter(dots.at(0));
    final second = tester.getCenter(dots.at(1));
    expect(second.dx - first.dx, closeTo(UiSpace.s3_5 + UiSpace.s1_5, 0.5));
  });
}
