import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import 'test_app.dart';

import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

void main() {
  testWidgets('toast appears and auto-dismisses after 2500ms', (tester) async {
    await tester.pumpWidget(
      testApp(
        home: UiToastHost(
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () => UiToast.of(context)
                  .push(text: 'Saved', icon: const Icon(Icons.check, size: 14)),
              child: const Text('save'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('save'));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2499));
    expect(find.text('Saved'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('toasts stack and each dismisses on its own timer', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: UiToastHost(
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () {
                final toast = UiToast.of(context);
                toast.push(text: 'First');
              },
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.tap(find.text('go'));
    await tester.pump();

    expect(find.text('First'), findsNWidgets(2));

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    expect(find.text('First'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pumpAndSettle();
    expect(find.text('First'), findsNothing);
  });

  testWidgets(
    'toast action runs once, dismisses the toast and honours duration',
    (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        testApp(
          home: UiToastHost(
            child: Builder(
              builder: (context) => TextButton(
                onPressed: () => UiToast.of(context).push(
                  text: 'Removed',
                  actionLabel: 'Undo',
                  duration: const Duration(seconds: 4),
                  onAction: () => taps++,
                ),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 3000));
      expect(find.text('Removed'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(taps, 1);
      expect(find.text('Removed'), findsNothing);
    },
  );

  for (final brightness in Brightness.values) {
    testWidgets('toast text is xs medium with tabular figures in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(
          brightness: brightness,
          home: UiToastHost(
            child: Builder(
              builder: (context) => TextButton(
                onPressed: () => UiToast.of(context).push(text: '3 left'),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('go'));
      await tester.pump();
      final text = tester.widget<Text>(find.text('3 left'));
      expect(text.style?.fontSize, 12);
      expect(text.style?.fontWeight, FontWeight.w500);
      expect(
        text.style?.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
      expect(text.style?.color, uiColorsFor(brightness, AccentId.indigo).text);
      await tester.pumpAndSettle(const Duration(seconds: 3));
    });
  }
}
