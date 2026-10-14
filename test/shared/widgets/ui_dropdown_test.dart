import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';

import 'test_app.dart';
import 'widget_test_host.dart';

void main() {
  testWidgets('selecting an option calls onChanged with its value', (
    tester,
  ) async {
    final picked = <String>[];
    await tester.pumpWidget(
      testApp(
        home: Center(
          child: SizedBox(
            width: 240,
            child: StatefulBuilder(
              builder: (context, setState) {
                final value = picked.isEmpty ? 'daily' : picked.last;
                return UiDropdown<String>(
                  options: const [
                    UiDropdownOption(value: 'daily', label: 'Daily'),
                    UiDropdownOption(value: 'weekly', label: 'Weekly'),
                    UiDropdownOption(
                      value: 'off',
                      label: 'Off',
                      disabled: true,
                    ),
                  ],
                  value: value,
                  onChanged: (next) => setState(() => picked.add(next)),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Daily'), findsOneWidget);
    expect(find.text('Weekly'), findsNothing);

    await tester.tap(find.text('Daily'));
    await tester.pumpAndSettle();
    expect(find.text('Weekly'), findsOneWidget);

    await tester.tap(find.text('Weekly'));
    await tester.pumpAndSettle();
    expect(picked, ['weekly']);
    expect(find.text('Weekly'), findsOneWidget);
    expect(find.text('Daily'), findsNothing);
  });

  testWidgets('shows placeholder and ignores taps when disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: const UiDropdown<String>(
          options: [UiDropdownOption(value: 'a', label: 'A')],
          value: null,
          onChanged: null,
        ),
      ),
    );

    expect(find.text('Select an option'), findsOneWidget);
    await tester.tap(find.text('Select an option'));
    await tester.pumpAndSettle();
    expect(find.text('A'), findsNothing);
  });

  for (final brightness in Brightness.values) {
    testWidgets('open list builds in $brightness with accent selection', (
      tester,
    ) async {
      await tester.pumpWidget(
        widgetTestHost(
          const UiDropdown<String>(
            options: [
              UiDropdownOption(value: 'daily', label: 'Daily'),
              UiDropdownOption(value: 'weekly', label: 'Weekly'),
            ],
            value: 'daily',
            onChanged: _noop,
          ),
          brightness: brightness,
        ),
      );
      await tester.tap(find.text('Daily'));
      await tester.pumpAndSettle();
      final ui = uiColorsFor(brightness, AccentId.indigo);
      final selectedLabel = tester.widget<Text>(find.text('Daily').last);
      expect(selectedLabel.style?.color, ui.accent);
      expect(selectedLabel.style?.fontWeight, FontWeight.w600);
      expect(find.text('Weekly'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('compact trigger is at least 32px tall with xs text', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: const SizedBox(
          width: 240,
          child: UiDropdown<String>(
            options: [UiDropdownOption(value: 'a', label: 'A')],
            value: 'a',
            onChanged: _noop,
            compact: true,
          ),
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(UiDropdown<String>)).height,
      greaterThanOrEqualTo(32),
    );
    expect(tester.widget<Text>(find.text('A')).style?.fontSize, 12);
  });
}

void _noop(String _) {}
