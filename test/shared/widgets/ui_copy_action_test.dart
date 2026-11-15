import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_copy_action.dart';

import 'test_app.dart';

void main() {
  testWidgets('copy swaps to a check for a moment and shows no toast', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      testApp(
        home: UiCopyAction(
          text: 'https://upfler.com/p/1',
          builder: (context, copied, copy) => TextButton(
            onPressed: copy,
            child: Text(copied ? 'done' : 'copy'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('copy'));
    await tester.pump();
    expect(copied, 'https://upfler.com/p/1');
    expect(find.text('done'), findsOneWidget);
    expect(find.text('Link copied'), findsNothing);

    await tester.pump(uiCopiedDuration + const Duration(milliseconds: 50));
    expect(find.text('copy'), findsOneWidget);
  });
}
