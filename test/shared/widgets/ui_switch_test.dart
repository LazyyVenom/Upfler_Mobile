import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_switch.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders on and off in $brightness', (tester) async {
      await tester.pumpWidget(
        themedHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final value in [true, false])
                UiSwitch(value: value, onChanged: (_) {}),
            ],
          ),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(UiSwitch), findsNWidgets(2));
    });
  }

  testWidgets('tap reports the inverted value', (tester) async {
    bool? reported;
    await tester.pumpWidget(
      widgetTestHost(
        UiSwitch(value: false, onChanged: (value) => reported = value),
      ),
    );
    await tester.tap(find.byType(UiSwitch));
    expect(reported, isTrue);
  });

  testWidgets('null onChanged blocks taps', (tester) async {
    await tester.pumpWidget(widgetTestHost(const UiSwitch(value: false)));
    await tester.tap(find.byType(UiSwitch));
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
  });

  testWidgets('track is 36 by 20', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiSwitch(value: true, onChanged: (_) {})),
    );
    expect(tester.getSize(find.byType(AnimatedContainer)), const Size(36, 20));
  });

  testWidgets('on state uses the accent track and a right-aligned knob', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(UiSwitch(value: true, onChanged: (_) {})),
    );
    final track = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect((track.decoration as BoxDecoration).color, UiColors.light().accent);
    expect(track.alignment, Alignment.centerRight);
  });

  testWidgets('reports toggled and enabled semantics', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiSwitch(value: true, onChanged: (_) {})),
    );
    final node = tester.getSemantics(find.byType(UiSwitch));
    expect(node.flagsCollection.isToggled, Tristate.isTrue);
    expect(node.flagsCollection.isEnabled, Tristate.isTrue);
  });

  testWidgets('tap area extends past the track height', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(UiSwitch(value: false, onChanged: (_) => taps++)),
    );
    final center = tester.getCenter(find.byType(AnimatedContainer));
    await tester.tapAt(center + const Offset(0, 13));
    expect(taps, 1);
  });
}
