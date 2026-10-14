import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';

import 'widget_test_host.dart';

BoxDecoration _pillDecoration(WidgetTester tester) {
  return tester
          .widget<AnimatedContainer>(find.byType(AnimatedContainer).first)
          .decoration!
      as BoxDecoration;
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders selected and unselected chips in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final selected in [true, false])
                UiChip(
                  label: 'Chip $selected',
                  selected: selected,
                  leadingIcon: const FaIcon(FontAwesomeIcons.tag),
                  onTap: () {},
                ),
            ],
          ),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Chip true'), findsOneWidget);
      expect(find.text('Chip false'), findsOneWidget);
      expect(find.byType(FaIcon), findsNWidgets(2));
    });
  }

  testWidgets('tap fires onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(UiChip(label: 'Work', onTap: () => taps++)),
    );
    await tester.tap(find.text('Work'));
    expect(taps, 1);
  });

  testWidgets('disabled chip blocks taps and dims', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(
        UiChip(label: 'Work', disabled: true, onTap: () => taps++),
      ),
    );
    await tester.tap(find.text('Work'));
    expect(taps, 0);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
  });

  testWidgets('selected chip uses the accent fill and is a pill', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(UiChip(label: 'Work', selected: true, onTap: () {})),
    );
    final ui = UiColors.light();
    final decoration = _pillDecoration(tester);
    expect(decoration.color, ui.accent);
    expect(decoration.borderRadius, UiRadius.brFull);
    expect(decoration.border, isNull);
    final text = tester.widget<Text>(find.text('Work'));
    expect(text.style?.color, ui.accentContrast);
    expect(text.style?.fontSize, UiTextSize.s11.fontSize);
  });

  testWidgets('unselected chip uses the surface fill and border', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(UiChip(label: 'Work', onTap: () {})),
    );
    final ui = UiColors.light();
    final decoration = _pillDecoration(tester);
    expect(decoration.color, ui.surface);
    expect(decoration.border, Border.all(color: ui.border));
  });

  testWidgets('chip hit height is at least 32 px', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiChip(label: 'Work', onTap: () {})),
    );
    expect(
      tester.getSize(find.byType(UiChip)).height,
      greaterThanOrEqualTo(32),
    );
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'rounded chip uses the lg radius and remove fires only its own tap in $brightness',
      (tester) async {
        var taps = 0;
        var removed = 0;
        await tester.pumpWidget(
          themedHost(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                UiChip(
                  label: 'Rounded',
                  shape: UiChipShape.rounded,
                  onTap: () => taps++,
                ),
                UiChip(
                  label: 'Removable',
                  onTap: () => taps++,
                  onRemove: () => removed++,
                  removeLabel: 'Remove Removable',
                ),
              ],
            ),
            brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        final rounded = _pillDecoration(tester);
        expect(rounded.borderRadius, UiRadius.brLg);
        await tester.tap(find.text('Removable'));
        expect(taps, 1);
        expect(removed, 0);
        await tester.tap(find.bySemanticsLabel('Remove Removable'));
        expect(removed, 1);
        expect(taps, 1);
      },
    );
  }
}
