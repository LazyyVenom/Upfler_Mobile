import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every tone and alignment in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedWidgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final tone in UiStatTileTone.values)
                for (final align in UiStatTileAlign.values)
                  UiStatTile(
                    label: '${tone.name}-${align.name}',
                    value: '12',
                    tone: tone,
                    align: align,
                  ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      for (final tone in UiStatTileTone.values) {
        for (final align in UiStatTileAlign.values) {
          expect(find.text('${tone.name}-${align.name}'), findsOneWidget);
        }
      }
    });
  }

  testWidgets('shows label, value and sub-label', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(label: 'Done', value: '8', subLabel: 'of 10'),
      ),
    );
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('of 10'), findsOneWidget);
  });

  testWidgets('value style follows valueSize, valueColor and bold weight', (
    tester,
  ) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(
          label: 'Focus',
          value: '24',
          valueSize: UiTextSize.xl2,
        ),
      ),
    );
    final text = tester.widget<Text>(find.text('24'));
    expect(text.style!.fontSize, 24);
    expect(text.style!.fontWeight, FontWeight.w700);
    expect(text.style!.height, 1);
  });

  testWidgets('icon renders inline and as an icon box', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(
          label: 'Pending',
          value: '3',
          icon: FontAwesomeIcons.clock,
        ),
      ),
    );
    expect(find.byType(FaIcon), findsOneWidget);
    expect(tester.widget<FaIcon>(find.byType(FaIcon)).size, 10);

    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(
          label: 'Streak',
          value: '9',
          icon: FontAwesomeIcons.fire,
          iconBox: true,
        ),
      ),
    );
    expect(find.byType(FaIcon), findsOneWidget);
    expect(tester.widget<FaIcon>(find.byType(FaIcon)).size, 12);
  });

  testWidgets('leading widget sits before the text block', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(
          label: 'Overall',
          value: '60%',
          leading: SizedBox(key: Key('ring'), width: 36, height: 36),
        ),
      ),
    );
    final ringLeft = tester.getTopLeft(find.byKey(const Key('ring'))).dx;
    final valueLeft = tester.getTopLeft(find.text('60%')).dx;
    expect(ringLeft, lessThan(valueLeft));
  });

  testWidgets('inset tone has no border and surface tones do', (tester) async {
    Border? borderOf(WidgetTester tester) {
      final container = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(UiStatTile),
              matching: find.byType(Container),
            )
            .first,
      );
      return (container.decoration! as BoxDecoration).border as Border?;
    }

    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(label: 'A', value: '1', tone: UiStatTileTone.inset),
      ),
    );
    expect(borderOf(tester), isNull);

    await tester.pumpWidget(
      themedWidgetTestHost(
        const UiStatTile(label: 'A', value: '1', tone: UiStatTileTone.raised),
      ),
    );
    expect(borderOf(tester), isNotNull);
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'icon-above layout stacks the icon over the label in $brightness',
      (tester) async {
        await tester.pumpWidget(
          themedWidgetTestHost(
            const UiStatTile(
              label: 'Bond',
              value: '12',
              icon: FontAwesomeIcons.heart,
              layout: UiStatTileLayout.iconAbove,
              align: UiStatTileAlign.center,
              subLabel: 'Sub',
              subLabelSize: UiTextSize.xs,
            ),
            brightness: brightness,
          ),
        );
        expect(tester.takeException(), isNull);
        final icon = tester.getCenter(find.byType(FaIcon));
        final label = tester.getCenter(find.text('Bond'));
        expect(icon.dy, lessThan(label.dy));
        expect(find.text('Sub'), findsOneWidget);
        expect(
          tester.widget<Text>(find.text('Sub')).style?.fontSize,
          UiTextSize.xs.fontSize,
        );
      },
    );
  }
}
