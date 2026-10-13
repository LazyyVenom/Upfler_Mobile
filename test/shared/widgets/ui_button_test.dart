import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every variant and size in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        widgetTestHost(
          SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final variant in UiButtonVariant.values)
                  for (final size in UiButtonSize.values)
                    UiButton(
                      label: '${variant.name}-${size.name}',
                      variant: variant,
                      size: size,
                      onPressed: () {},
                    ),
              ],
            ),
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      for (final variant in UiButtonVariant.values) {
        for (final size in UiButtonSize.values) {
          expect(find.text('${variant.name}-${size.name}'), findsOneWidget);
        }
      }
    });
  }

  testWidgets('onPressed fires on tap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(UiButton(label: 'Save', onPressed: () => taps++)),
    );
    await tester.tap(find.text('Save'));
    expect(taps, 1);
  });

  testWidgets('null onPressed disables the button and dims it', (tester) async {
    await tester.pumpWidget(widgetTestHost(const UiButton(label: 'Save')));
    expect(find.byType(Opacity), findsOneWidget);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
    await tester.tap(find.text('Save'));
  });

  testWidgets('loading shows spinner, loading label and blocks taps', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Save',
          loadingLabel: 'Saving',
          loading: true,
          onPressed: () => taps++,
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Saving'), findsOneWidget);
    expect(find.text('Save'), findsNothing);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
    await tester.tap(find.text('Saving'));
    expect(taps, 0);
  });

  testWidgets('leftIcon and rightIcon render around the label', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        const UiButton(
          label: 'Next',
          leftIcon: FaIcon(FontAwesomeIcons.arrowLeft),
          rightIcon: FaIcon(FontAwesomeIcons.arrowRight),
        ),
      ),
    );
    expect(find.byType(FaIcon), findsNWidgets(2));
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('iconOnly hides the label', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        const UiButton(
          label: 'Close',
          iconOnly: true,
          leftIcon: FaIcon(FontAwesomeIcons.xmark),
        ),
      ),
    );
    expect(find.text('Close'), findsNothing);
    expect(find.byType(FaIcon), findsOneWidget);
  });

  testWidgets('fullWidth stretches to the parent width', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        SizedBox(
          width: 300,
          child: UiButton(label: 'Wide', fullWidth: true, onPressed: () {}),
        ),
      ),
    );
    expect(tester.getSize(find.byType(UiButton)).width, 300);
  });

  testWidgets('outline background changes to hover while pressed', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Press',
          variant: UiButtonVariant.outline,
          onPressed: () {},
        ),
      ),
    );
    final ui = UiColors.light();
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Press')),
    );
    await tester.pumpAndSettle();
    final decoration =
        tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer).first)
                .decoration!
            as BoxDecoration;
    expect(decoration.color, ui.hover);
    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('active draws an accent ring', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(UiButton(label: 'Tab', active: true, onPressed: () {})),
    );
    final ring = find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is BoxDecoration &&
          (widget.decoration as BoxDecoration).border?.top.width == 2,
    );
    expect(ring, findsOneWidget);
  });
}
