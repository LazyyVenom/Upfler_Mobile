import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';

import 'test_app.dart';

import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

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

  testWidgets('shows a back chevron only on a pushed page', (tester) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const Material(child: UiPageHeader(title: 'Root')),
      ),
    );
    expect(find.bySemanticsLabel('Back'), findsNothing);

    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => const Material(child: UiPageHeader(title: 'Inner')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Back'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Root'), findsOneWidget);
    expect(find.text('Inner'), findsNothing);
  });

  for (final brightness in Brightness.values) {
    testWidgets('title is lg bold heading text in $brightness', (tester) async {
      await tester.pumpWidget(
        testApp(
          brightness: brightness,
          home: const UiPageHeader(title: 'Habits', subtitle: 'Routines'),
        ),
      );
      final title = tester.widget<Text>(find.text('Habits'));
      expect(title.style?.fontSize, 18);
      expect(title.style?.fontWeight, FontWeight.w700);
      expect(
        title.style?.color,
        uiColorsFor(brightness, AccentId.indigo).textHeading,
      );
      expect(tester.widget<Text>(find.text('Routines')).style?.fontSize, 14);
    });
  }
}
