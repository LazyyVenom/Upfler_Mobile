import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

import 'test_app.dart';

import 'package:upfler_mobile/shared/widgets/ui_button.dart';

void main() {
  testWidgets('sheet opens with title and body and closes via close button', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showUiSheet<void>(
              context,
              title: 'Edit habit',
              builder: (_) => const Text('Sheet body'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Edit habit'), findsOneWidget);
    expect(find.text('Sheet body'), findsOneWidget);

    await tester.tap(find.byTooltip('Close dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Edit habit'), findsNothing);
    expect(find.text('Sheet body'), findsNothing);
  });

  testWidgets('sheet returns the value popped from its body', (tester) async {
    Object? result;
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showUiSheet<String>(
                context,
                title: 'Pick',
                builder: (sheetContext) => TextButton(
                  onPressed: () => Navigator.of(sheetContext).pop('chosen'),
                  child: const Text('choose'),
                ),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('choose'));
    await tester.pumpAndSettle();
    expect(result, 'chosen');
  });

  for (final brightness in Brightness.values) {
    testWidgets('sheet builds in $brightness with title and close target', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(
          brightness: brightness,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => showUiSheet<void>(
                context,
                title: 'Edit habit',
                builder: (_) => const Text('Sheet body'),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(find.text('Edit habit')).style?.fontSize, 16);
      final close = tester.getSize(find.byTooltip('Close dialog'));
      expect(close.width, greaterThanOrEqualTo(32));
      expect(close.height, greaterThanOrEqualTo(32));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('sheet without close button hides it', (tester) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showUiSheet<void>(
              context,
              title: 'Locked',
              showCloseButton: false,
              builder: (_) => const Text('Body'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Close dialog'), findsNothing);
  });

  testWidgets('sheet without a title or close button renders only the body', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => UiButton(
            label: 'open',
            onPressed: () => showUiSheet<void>(
              context,
              showCloseButton: false,
              builder: (_) => const Text('Body only'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Body only'), findsOneWidget);
    expect(find.byTooltip('Close dialog'), findsNothing);
  });

  testWidgets(
    'full height sheet fills the screen height and keeps the header',
    (tester) async {
      await tester.pumpWidget(
        testApp(
          home: Builder(
            builder: (context) => UiButton(
              label: 'open',
              onPressed: () => showUiSheet<void>(
                context,
                title: 'Studio',
                fullHeight: true,
                builder: (_) => const SizedBox.expand(child: Text('Editor')),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Studio'), findsOneWidget);
      expect(find.text('Editor'), findsOneWidget);
      expect(find.byTooltip('Close dialog'), findsOneWidget);
    },
  );

  testWidgets('sheet opened from a nested navigator covers the bottom bar', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: Column(
          children: [
            Expanded(
              child: Navigator(
                onGenerateRoute: (_) => MaterialPageRoute<void>(
                  builder: (_) => Builder(
                    builder: (context) => TextButton(
                      onPressed: () => showUiSheet<void>(
                        context,
                        title: 'Nested',
                        builder: (sheetContext) => TextButton(
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('close sheet'),
                        ),
                      ),
                      child: const Text('open'),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(key: ValueKey('bottom-bar'), height: 60),
          ],
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final screen = tester.getRect(find.byType(MaterialApp));
    final barrier = tester.getRect(find.byType(ModalBarrier).last);
    expect(barrier.bottom, screen.bottom);
    expect(barrier.top, screen.top);

    await tester.tap(find.text('close sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Nested'), findsNothing);
  });

  testWidgets('closing a sheet with a focused field drops focus', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showUiSheet<void>(
              context,
              title: 'Edit',
              builder: (_) => const TextField(),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );

    await tester.tap(find.byTooltip('Close dialog'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNothing);
    expect(
      FocusManager.instance.primaryFocus?.context?.widget,
      isNot(isA<EditableText>()),
    );
  });

  testWidgets('last button clears the iOS Done bar above the keyboard', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 900);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(
          UiColors.light(),
          Brightness.light,
        ).copyWith(platform: TargetPlatform.iOS),
        home: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showUiSheet<void>(
                context,
                title: 'Numbers',
                builder: (_) => Column(
                  children: [
                    const UiInput(keyboardType: TextInputType.number),
                    UiButton(label: 'Save', onPressed: () {}),
                  ],
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();

    final doneTop = tester.getTopLeft(find.text('Done')).dy;
    final saveBottom = tester.getBottomLeft(find.byType(UiButton)).dy;
    expect(saveBottom, lessThanOrEqualTo(doneTop));
    expect(tester.getSize(find.byType(UiButton)).height, greaterThan(0));
  });
}
