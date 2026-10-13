import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

import 'test_app.dart';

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
}
