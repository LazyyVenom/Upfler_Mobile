import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar_collection.dart';

import '../../../shared/widgets/test_app.dart';

Future<void> _open(WidgetTester tester, {required int jars}) async {
  await tester.pumpWidget(
    testApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => showTaskJarCollection(
            context,
            completedJars: jars,
            totalCompleted: jars * 50 + 7,
          ),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('an empty collection keeps the rule and closes from the X', (
    tester,
  ) async {
    await _open(tester, jars: 0);

    expect(find.text('No sealed jars yet'), findsOneWidget);
    expect(find.textContaining('Every 50 completed tasks'), findsOneWidget);
    expect(find.text('Close'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Close dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Jar Collection'), findsNothing);
  });

  testWidgets('sealed jars show plain counts', (tester) async {
    await _open(tester, jars: 2);

    expect(find.text('2'), findsOneWidget);
    expect(find.text('107'), findsOneWidget);
    expect(find.text('Jar 1'), findsOneWidget);
    expect(find.text('Jar 2'), findsOneWidget);
  });
}
