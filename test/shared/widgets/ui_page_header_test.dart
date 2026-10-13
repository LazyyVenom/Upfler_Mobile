import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';

import 'test_app.dart';

void main() {
  testWidgets('renders title, subtitle, badge and actions', (tester) async {
    await tester.pumpWidget(
      testApp(
        home: UiPageHeader(
          title: 'Habits',
          subtitle: 'Track your routines',
          badge: const Text('Beta'),
          actions: [
            TextButton(onPressed: () {}, child: const Text('Add')),
            TextButton(onPressed: () {}, child: const Text('Filter')),
          ],
        ),
      ),
    );

    expect(find.text('Habits'), findsOneWidget);
    expect(find.text('Track your routines'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Filter'), findsOneWidget);
  });

  testWidgets('renders without actions or subtitle', (tester) async {
    await tester.pumpWidget(testApp(home: const UiPageHeader(title: 'Feed')));
    expect(find.text('Feed'), findsOneWidget);
    expect(find.byType(TextButton), findsNothing);
  });
}
