import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders all sizes with label, hint and error in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        widgetTestHost(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final size in UiInputSize.values)
                UiInput(
                  label: 'Email ${size.name}',
                  hint: 'you@example.com',
                  errorText: 'Required',
                  size: size,
                  prefix: const FaIcon(FontAwesomeIcons.magnifyingGlass),
                ),
            ],
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Email sm'), findsOneWidget);
      expect(find.text('Email md'), findsOneWidget);
      expect(find.text('Required'), findsNWidgets(2));
      expect(find.text('you@example.com'), findsNWidgets(2));
    });
  }

  testWidgets('onChanged and controller receive typed text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    String? changed;
    await tester.pumpWidget(
      widgetTestHost(
        UiInput(
          controller: controller,
          hint: 'Search',
          onChanged: (value) => changed = value,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'habit');
    expect(changed, 'habit');
    expect(controller.text, 'habit');
  });

  testWidgets('obscure toggle switches visibility', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiInput(obscure: true, hint: 'Password')),
    );
    TextField field() => tester.widget<TextField>(find.byType(TextField));
    expect(field().obscureText, isTrue);
    await tester.tap(find.byKey(const ValueKey('ui-input-obscure-toggle')));
    await tester.pump();
    expect(field().obscureText, isFalse);
    expect(find.byType(FaIcon), findsOneWidget);
  });

  testWidgets('textarea mode allows multiple lines', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiInput(minLines: 3, maxLines: null, hint: 'Notes')),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.maxLines, isNull);
    expect(field.minLines, 3);
  });

  testWidgets('maxLength is passed to the field', (tester) async {
    await tester.pumpWidget(widgetTestHost(const UiInput(maxLength: 5)));
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.maxLength, 5);
  });

  testWidgets('disabled input does not accept text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      widgetTestHost(UiInput(controller: controller, enabled: false)),
    );
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
    await tester.enterText(find.byType(TextField), 'x');
    expect(controller.text, isEmpty);
  });

  for (final size in UiInputSize.values) {
    final expectedHeight = size == UiInputSize.md ? 42.0 : 30.0;
    final expectedRadius = size == UiInputSize.md
        ? UiRadius.brXl
        : UiRadius.brLg;

    testWidgets('${size.name} field matches the website box and radius', (
      tester,
    ) async {
      await tester.pumpWidget(widgetTestHost(UiInput(size: size)));
      final field = find
          .ancestor(
            of: find.byType(TextField),
            matching: find.byType(AnimatedContainer),
          )
          .first;
      expect(tester.getSize(field).height, expectedHeight);
      final decoration =
          tester.widget<AnimatedContainer>(field).decoration! as BoxDecoration;
      expect(decoration.borderRadius, expectedRadius);
    });
  }

  testWidgets('error text uses the danger color and xs size', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(const UiInput(errorText: 'Required')),
    );
    final text = tester.widget<Text>(find.text('Required'));
    expect(text.style?.fontSize, 12);
    expect(
      text.style?.color,
      uiColorsFor(Brightness.light, AccentId.indigo).danger,
    );
  });

  testWidgets('obscure toggle is a 32px tap target with a label', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(const UiInput(obscure: true, hint: 'Password')),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('ui-input-obscure-toggle'))),
      const Size(32, 32),
    );
    expect(find.bySemanticsLabel('Show password'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ui-input-obscure-toggle')));
    await tester.pump();
    expect(find.bySemanticsLabel('Hide password'), findsOneWidget);
  });

  testWidgets('input draws exactly one border around the field', (
    tester,
  ) async {
    await tester.pumpWidget(widgetTestHost(const UiInput(hint: 'Search')));
    final field = tester.widget<TextField>(find.byType(TextField));
    final decoration = field.decoration!;
    expect(decoration.border, InputBorder.none);
    expect(decoration.enabledBorder, InputBorder.none);
    expect(decoration.focusedBorder, InputBorder.none);
    expect(decoration.filled, isFalse);
    expect(decoration.contentPadding, EdgeInsets.zero);
    final boxes = tester.widgetList<AnimatedContainer>(
      find.descendant(
        of: find.byType(UiInput),
        matching: find.byType(AnimatedContainer),
      ),
    );
    expect(boxes, hasLength(1));
  });
}
