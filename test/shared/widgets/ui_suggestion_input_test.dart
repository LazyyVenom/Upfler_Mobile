import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/widgets/ui_suggestion_input.dart';

import 'widget_test_host.dart';

void main() {
  group('filterSuggestions', () {
    test('puts prefix matches before substring matches', () {
      expect(filterSuggestions(['Self Focus', 'Focus', 'Health'], 'fo'), [
        'Focus',
        'Self Focus',
      ]);
    });

    test('hides the exact value and duplicate casings', () {
      expect(
        filterSuggestions(['Focus', 'focus', 'Fitness'], 'FOCUS'),
        isEmpty,
      );
      expect(filterSuggestions(['Focus', 'focus', 'Fitness'], ''), [
        'Focus',
        'Fitness',
      ]);
    });

    test('caps the number of suggestions', () {
      final many = [for (var i = 0; i < 20; i++) 'Tag $i'];
      expect(filterSuggestions(many, '', limit: 8), hasLength(8));
    });
  });

  for (final brightness in Brightness.values) {
    testWidgets('filters while typing and fills on tap in $brightness', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      final changes = <String>[];
      await tester.pumpWidget(
        widgetTestHost(
          UiSuggestionInput(
            controller: controller,
            label: 'Category',
            hint: '(optional)',
            suggestions: const ['Health', 'Focus', 'Habits'],
            onChanged: changes.add,
          ),
          brightness: brightness,
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Health'), findsOneWidget);
      expect(find.text('Focus'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'ha');
      await tester.pump();
      expect(find.text('Habits'), findsOneWidget);
      expect(find.text('Health'), findsNothing);

      await tester.enterText(find.byType(TextField), 'h');
      await tester.pump();
      await tester.tap(find.text('Health'));
      await tester.pump();
      expect(controller.text, 'Health');
      expect(changes.last, 'Health');
      expect(find.byKey(const ValueKey('suggestion-Health')), findsNothing);
      expect(find.text('Habits'), findsNothing);
    });
  }

  testWidgets('shows no suggestion row without matches', (tester) async {
    final controller = TextEditingController(text: 'Brand new');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      widgetTestHost(
        UiSuggestionInput(
          controller: controller,
          suggestions: const ['Health'],
        ),
      ),
    );
    expect(find.byType(SingleChildScrollView), findsNothing);
  });
}
