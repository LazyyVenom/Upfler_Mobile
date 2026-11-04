import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import 'widget_test_host.dart';

BoxDecoration _decorationOf(WidgetTester tester, Finder finder) {
  return tester
          .widget<AnimatedContainer>(
            find
                .descendant(
                  of: finder,
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          )
          .decoration!
      as BoxDecoration;
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('renders every variant and size in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        themedHost(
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
                for (final size in UiButtonSize.values)
                  UiIconButton(
                    icon: const FaIcon(FontAwesomeIcons.xmark),
                    semanticLabel: 'close-${size.name}',
                    size: size,
                    onPressed: () {},
                  ),
              ],
            ),
          ),
          brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      for (final variant in UiButtonVariant.values) {
        for (final size in UiButtonSize.values) {
          expect(find.text('${variant.name}-${size.name}'), findsOneWidget);
        }
      }
      expect(find.byType(FaIcon), findsNWidgets(UiButtonSize.values.length));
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
          semanticLabel: 'Close',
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

  testWidgets('md matches the website padding, radius and type', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(UiButton(label: 'Save', onPressed: () {})),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      container.padding,
      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
    expect(
      (container.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(UiRadius.xl),
    );
    final text = tester.widget<Text>(find.text('Save'));
    expect(text.style?.fontSize, UiTextSize.sm.fontSize);
    expect(text.style?.fontWeight, FontWeight.w600);
  });

  testWidgets('xs uses 10x4 padding and 8 px radius', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(label: 'Tiny', size: UiButtonSize.xs, onPressed: () {}),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      container.padding,
      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    );
    expect(
      (container.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(UiRadius.lg),
    );
  });

  testWidgets('foregroundColor overrides the variant text color', (
    tester,
  ) async {
    const color = Color(0xFF123456);
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Tint',
          variant: UiButtonVariant.outline,
          foregroundColor: color,
          onPressed: () {},
        ),
      ),
    );
    final text = tester.widget<Text>(find.text('Tint'));
    expect(text.style?.color, color);
  });

  testWidgets('UiIconButton exposes its semantics label and fires', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      widgetTestHost(
        UiIconButton(
          icon: const FaIcon(FontAwesomeIcons.xmark),
          semanticLabel: 'Close dialog',
          variant: UiButtonVariant.ghost,
          size: UiButtonSize.sm,
          onPressed: () => taps++,
        ),
      ),
    );
    expect(find.bySemanticsLabel('Close dialog'), findsOneWidget);
    await tester.tap(find.byType(UiIconButton));
    expect(taps, 1);
  });

  testWidgets('UiIconButton uses the icon-only padding', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiIconButton(
          icon: const FaIcon(FontAwesomeIcons.xmark),
          semanticLabel: 'Close',
          size: UiButtonSize.lg,
          onPressed: () {},
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(container.padding, const EdgeInsets.all(12));
    expect(
      (container.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(UiRadius.xl2),
    );
    expect(
      _decorationOf(tester, find.byType(UiIconButton)).color,
      UiColors.light().bold,
    );
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'tint gives a tinted fill, border and foreground in $brightness',
      (tester) async {
        const green = Color(0xFF16A34A);
        await tester.pumpWidget(
          themedWidgetTestHost(
            UiButton(
              label: 'Like',
              variant: UiButtonVariant.outline,
              tint: green,
              onPressed: () {},
            ),
            brightness: brightness,
          ),
        );
        final decoration =
            tester
                    .widgetList<AnimatedContainer>(
                      find.byType(AnimatedContainer),
                    )
                    .first
                    .decoration!
                as BoxDecoration;
        expect(decoration.color, green.withValues(alpha: 0.15));
        expect(
          decoration.border,
          Border.all(
            color: green.withValues(alpha: 0.3),
            width: UiBorder.width,
          ),
        );
        expect(tester.widget<Text>(find.text('Like')).style?.color, green);
      },
    );
  }

  testWidgets('iconOnly keeps a 32px minimum tap target', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        const UiButton(
          iconOnly: true,
          size: UiButtonSize.xs,
          semanticLabel: 'Close',
          leftIcon: FaIcon(FontAwesomeIcons.xmark, size: UiIconSize.xs),
        ),
      ),
    );
    final size = tester.getSize(find.byType(UiButton));
    expect(size.width, greaterThanOrEqualTo(UiSpace.s8));
    expect(size.height, greaterThanOrEqualTo(UiSpace.s8));
  });

  test('iconOnly requires a semantic label', () {
    expect(
      () => UiButton(iconOnly: true, leftIcon: const SizedBox()),
      throwsAssertionError,
    );
  });

  testWidgets('sizes to its content inside a Wrap', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        SizedBox(
          width: 400,
          child: Wrap(
            children: [
              UiButton(label: 'Save', onPressed: () {}),
              UiButton(
                iconOnly: true,
                semanticLabel: 'Close',
                leftIcon: const FaIcon(FontAwesomeIcons.xmark),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
    final buttons = find.byType(UiButton);
    expect(tester.getSize(buttons.first).width, lessThan(120));
    expect(tester.getSize(buttons.last).width, lessThan(60));
  });

  testWidgets('pill shape keeps the website padding and full radius', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Start',
          shape: UiButtonShape.pill,
          variant: UiButtonVariant.accent,
          onPressed: () {},
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      container.padding,
      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
    );
    expect(
      (container.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(UiRadius.full),
    );
    expect(
      tester.widget<Text>(find.text('Start')).style?.fontWeight,
      FontWeight.w700,
    );
  });

  testWidgets('textSize overrides the size preset text', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Close',
          variant: UiButtonVariant.outline,
          size: UiButtonSize.md,
          textSize: UiTextSize.xs,
          onPressed: () {},
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      container.padding,
      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
    expect(tester.widget<Text>(find.text('Close')).style?.fontSize, 12);
  });

  testWidgets('minWidth reserves the width of a pill button', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Start',
          shape: UiButtonShape.pill,
          minWidth: 170,
          onPressed: () {},
        ),
      ),
    );
    expect(tester.getSize(find.byType(UiButton)).width, 170);
  });

  testWidgets('success variant uses the success tone with inverse text', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Finish',
          variant: UiButtonVariant.success,
          onPressed: () {},
        ),
      ),
    );
    final ui = UiColors.light();
    final decoration =
        tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer).first)
                .decoration!
            as BoxDecoration;
    expect(decoration.color, ui.success);
    expect(
      tester.widget<Text>(find.text('Finish')).style?.color,
      ui.textInverse,
    );
  });

  testWidgets('fills an Expanded slot with the label centered', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        SizedBox(
          width: 300,
          child: Row(
            children: [
              Expanded(
                child: UiButton(label: 'Fill', onPressed: () {}),
              ),
            ],
          ),
        ),
      ),
    );
    final button = tester.getRect(find.byType(UiButton));
    expect(button.width, 300);
    expect(
      tester.getCenter(find.text('Fill')).dx,
      closeTo(button.center.dx, 0.5),
    );
  });

  testWidgets('fills a stretch Column with the label centered', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        SizedBox(
          width: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [UiButton(label: 'Create', onPressed: () {})],
          ),
        ),
      ),
    );
    final button = tester.getRect(find.byType(UiButton));
    expect(button.width, 300);
    expect(
      tester.getCenter(find.text('Create')).dx,
      closeTo(button.center.dx, 0.5),
    );
  });

  testWidgets('sizes to its content in a loose Row', (tester) async {
    await tester.pumpWidget(
      widgetTestHost(
        SizedBox(
          width: 400,
          child: Row(
            children: [UiButton(label: 'Loose', onPressed: () {})],
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byType(UiButton)).width, lessThan(120));
  });

  testWidgets('pressed scale is 0.96 for pill and 0.98 for rounded', (
    tester,
  ) async {
    for (final shape in UiButtonShape.values) {
      await tester.pumpWidget(
        widgetTestHost(
          UiButton(label: 'Scale', shape: shape, onPressed: () {}),
        ),
      );
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Scale')),
      );
      await tester.pumpAndSettle();
      final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale));
      expect(scale.scale, shape == UiButtonShape.pill ? 0.96 : 0.98);
      await gesture.up();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('pill sm uses the website px-5 py-3.5 xs semibold spec', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Reset',
          shape: UiButtonShape.pill,
          size: UiButtonSize.sm,
          onPressed: () {},
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      container.padding,
      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    );
    final text = tester.widget<Text>(find.text('Reset'));
    expect(text.style?.fontSize, UiTextSize.xs.fontSize);
    expect(text.style?.fontWeight, FontWeight.w600);
  });

  testWidgets('weight and radius overrides apply to a rounded button', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        UiButton(
          label: 'Log',
          size: UiButtonSize.sm,
          weight: UiWeight.bold,
          radius: UiRadius.xl2,
          onPressed: () {},
        ),
      ),
    );
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer).first,
    );
    expect(
      (container.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(UiRadius.xl2),
    );
    expect(
      tester.widget<Text>(find.text('Log')).style?.fontWeight,
      FontWeight.w700,
    );
  });

  testWidgets('outline and filled variants render at identical sizes', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        Column(
          children: [
            UiButton(
              key: const ValueKey('outline'),
              label: 'Cancel',
              variant: UiButtonVariant.outline,
              onPressed: () {},
            ),
            UiButton(
              key: const ValueKey('filled'),
              label: 'Cancel',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('outline'))),
      tester.getSize(find.byKey(const ValueKey('filled'))),
    );
  });
}
