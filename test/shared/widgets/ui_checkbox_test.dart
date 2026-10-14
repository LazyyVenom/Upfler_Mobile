import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every size checked and unchecked in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiCheckboxSize.values)
                for (final value in [true, false])
                  UiCheckbox(value: value, size: size, onChanged: (_) {}),
            ],
          ),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(FaIcon), findsNWidgets(UiCheckboxSize.values.length));
    });
  }

  testWidgets('tap reports the inverted value', (tester) async {
    bool? reported;
    await tester.pumpWidget(
      widgetTestHost(
        UiCheckbox(
          value: false,
          onChanged: (value) => reported = value,
          semanticLabel: 'Done',
        ),
      ),
    );
    await tester.tap(find.byType(UiCheckbox));
    expect(reported, isTrue);
  });

  testWidgets('null onChanged ignores taps', (tester) async {
    await tester.pumpWidget(widgetTestHost(const UiCheckbox(value: true)));
    await tester.tap(find.byType(UiCheckbox));
    expect(find.byType(FaIcon), findsOneWidget);
  });

  for (final entry in {
    UiCheckboxSize.xs: 16.0,
    UiCheckboxSize.sm: 20.0,
    UiCheckboxSize.micro: 14.0,
  }.entries) {
    testWidgets('${entry.key.name} box is ${entry.value} px', (tester) async {
      await tester.pumpWidget(
        widgetTestHost(UiCheckbox(value: true, size: entry.key)),
      );
      final size = tester.getSize(find.byType(AnimatedContainer));
      expect(size, Size(entry.value, entry.value));
    });
  }

  testWidgets('checked fills with the accent and casts the xs2 shadow', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(UiCheckbox(value: true, onChanged: (_) {})),
    );
    final ui = UiColors.light();
    final decoration =
        tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer))
                .decoration!
            as BoxDecoration;
    expect(decoration.color, ui.accent);
    expect(decoration.boxShadow, UiShadow.xs2);
    expect(decoration.borderRadius, BorderRadius.circular(UiRadius.md));
  });

  testWidgets('hit area reaches 32 px around a 16 px box', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(UiCheckbox(value: false, onChanged: (_) => taps++)),
    );
    final center = tester.getCenter(find.byType(AnimatedContainer));
    await tester.tapAt(center + const Offset(14, 0));
    expect(taps, 1);
  });

  testWidgets('read-only checkbox shows state without responding to taps', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      widgetTestHost(
        const UiCheckbox(value: true, readOnly: true, semanticLabel: 'Done'),
      ),
    );
    expect(find.byType(FaIcon), findsOneWidget);
    expect(find.byType(GestureDetector), findsNothing);
    final node = tester.getSemantics(find.bySemanticsLabel('Done'));
    expect(node.flagsCollection.isChecked, ui.CheckedState.isTrue);
    expect(node.flagsCollection.isReadOnly, isTrue);
    semantics.dispose();
  });
}
