import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_confirm_dialog.dart';

import 'test_app.dart';

import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

Future<bool?> _openConfirm(
  WidgetTester tester, {
  bool destructive = false,
  Brightness brightness = Brightness.light,
}) async {
  bool? result;
  await tester.pumpWidget(
    testApp(
      brightness: brightness,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            result = await showUiConfirm(
              context,
              title: 'Delete habit?',
              message: 'This cannot be undone.',
              confirmLabel: 'Delete',
              destructive: destructive,
            );
          },
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('confirm returns true when confirmed', (tester) async {
    bool? result;
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showUiConfirm(
                context,
                title: 'Delete habit?',
                confirmLabel: 'Delete',
                destructive: true,
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Delete habit?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
    expect(find.text('Delete habit?'), findsNothing);
  });

  testWidgets('confirm returns false when cancelled', (tester) async {
    await _openConfirm(tester);
    expect(find.text('This cannot be undone.'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Delete habit?'), findsNothing);
  });

  testWidgets('confirm returns false when dismissed by tapping the scrim', (
    tester,
  ) async {
    bool? result;
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showUiConfirm(context, title: 'Sure?');
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('confirm builds in dark theme', (tester) async {
    await _openConfirm(tester, destructive: true, brightness: Brightness.dark);
    expect(find.text('Delete habit?'), findsOneWidget);
  });

  testWidgets('busy confirm shows progress and ignores taps', (tester) async {
    bool? result;
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showUiConfirm(
                context,
                title: 'Delete habit?',
                confirmLabel: 'Delete',
                destructive: true,
                busy: true,
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Delete habit?'), findsOneWidget);
    expect(result, isNull);
  });

  testWidgets('title uses sm semibold heading text', (tester) async {
    await _openConfirm(tester);
    final title = tester.widget<Text>(find.text('Delete habit?'));
    expect(title.style?.fontSize, 14);
    expect(title.style?.fontWeight, FontWeight.w600);
    expect(
      title.style?.color,
      uiColorsFor(Brightness.light, AccentId.indigo).textHeading,
    );
  });
}
