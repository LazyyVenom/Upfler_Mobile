import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import 'test_app.dart';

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
}
