import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import 'test_app.dart';

Widget _host(void Function(BuildContext context) onPressed, {Widget? extra}) {
  return testApp(
    home: UiToastHost(
      child: Column(
        children: [
          Builder(
            builder: (context) => TextButton(
              onPressed: () => onPressed(context),
              child: const Text('go'),
            ),
          ),
          ?extra,
        ],
      ),
    ),
  );
}

void main() {
  testWidgets('toast appears and auto-dismisses after 2500ms', (tester) async {
    await tester.pumpWidget(
      _host(
        (context) =>
            UiToast.of(context)
                .push(text: 'Saved', icon: const Icon(Icons.check, size: 14)),
      ),
    );

    await tester.tap(find.text('go'));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2499));
    expect(find.text('Saved'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('a new toast replaces the current one', (tester) async {
    var count = 0;
    await tester.pumpWidget(
      _host((context) => UiToast.of(context).push(text: 'Toast ${++count}')),
    );

    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    expect(find.text('Toast 1'), findsNothing);
    expect(find.text('Toast 2'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
    expect(find.text('Toast 2'), findsNothing);
  });

  testWidgets('a toast with an action is never replaced, others queue', (
    tester,
  ) async {
    var count = 0;
    final dismissed = <String>[];
    await tester.pumpWidget(
      _host((context) {
        final n = ++count;
        UiToast.of(context).push(
          text: 'Deleted $n',
          actionLabel: 'Undo',
          onAction: () {},
          duration: const Duration(seconds: 4),
          onDismissed: () => dismissed.add('Deleted $n'),
        );
      }),
    );

    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('Deleted 1'), findsOneWidget);
    expect(find.text('Deleted 2'), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(dismissed, ['Deleted 1']);
    expect(find.text('Deleted 2'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Deleted 2'), findsNothing);
    expect(dismissed, ['Deleted 1']);
  });

  testWidgets('a toast without an action lets taps through', (tester) async {
    var behind = 0;
    await tester.pumpWidget(
      testApp(
        home: UiToastHost(
          child: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => behind++,
                ),
              ),
              Builder(
                builder: (context) => TextButton(
                  onPressed: () => UiToast.of(context).push(text: 'Info'),
                  child: const Text('go'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Info'), warnIfMissed: false);
    expect(behind, 1);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('toast is full width with 16px margins above the safe area', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(bottom: 102);
    addTearDown(tester.view.resetPadding);
    await tester.pumpWidget(
      _host((context) => UiToast.of(context).push(text: 'Hello')),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    final screen = tester.getSize(find.byType(UiToastHost));
    final rect = tester.getRect(
      find
          .ancestor(of: find.text('Hello'), matching: find.byType(DecoratedBox))
          .first,
    );
    final ratio = tester.view.devicePixelRatio;
    expect(rect.left, 16);
    expect(rect.right, screen.width - 16);
    expect(rect.bottom, screen.height - 102 / ratio - 8);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('toast sits above a visible UiToastInset', (tester) async {
    await tester.pumpWidget(
      _host(
        (context) => UiToast.of(context).push(text: 'Hello'),
        extra: const UiToastInset(height: 60, child: SizedBox(height: 60)),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    final screen = tester.getSize(find.byType(UiToastHost));
    final rect = tester.getRect(
      find
          .ancestor(of: find.text('Hello'), matching: find.byType(DecoratedBox))
          .first,
    );
    expect(rect.bottom, screen.height - 60 - 8);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('an offstage UiToastInset does not lift the toast', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        (context) => UiToast.of(context).push(text: 'Hello'),
        extra: const TickerMode(
          enabled: false,
          child: UiToastInset(height: 60, child: SizedBox(height: 60)),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    final screen = tester.getSize(find.byType(UiToastHost));
    final rect = tester.getRect(
      find
          .ancestor(of: find.text('Hello'), matching: find.byType(DecoratedBox))
          .first,
    );
    expect(rect.bottom, screen.height - 8);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('swiping an action toast down dismisses it', (tester) async {
    var dismissed = 0;
    await tester.pumpWidget(
      _host(
        (context) => UiToast.of(context).push(
          text: 'Swipe me',
          actionLabel: 'Undo',
          onAction: () {},
          onDismissed: () => dismissed++,
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    await tester.drag(find.text('Swipe me'), const Offset(0, 80));
    await tester.pumpAndSettle();
    expect(find.text('Swipe me'), findsNothing);
    expect(dismissed, 1);
  });

  testWidgets(
    'toast action runs once, dismisses the toast and honours duration',
    (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _host(
          (context) => UiToast.of(context).push(
            text: 'Removed',
            actionLabel: 'Undo',
            duration: const Duration(seconds: 4),
            onAction: () => taps++,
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

  testWidgets('error tone shows a danger-coloured leading icon', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        (context) =>
            UiToast.of(context).push(text: 'Failed', tone: UiToastTone.error),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pump();

    final icon = find.byType(FaIcon);
    expect(icon, findsOneWidget);
    final theme = tester.widget<IconTheme>(
      find.ancestor(of: icon, matching: find.byType(IconTheme)).first,
    );
    expect(theme.data.color, UiColors.light().danger);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  for (final brightness in Brightness.values) {
    testWidgets('toast text is sm medium with tabular figures in $brightness', (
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
      expect(text.style?.fontSize, 14);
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
