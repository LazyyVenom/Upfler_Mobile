import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_detail_header.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';

const _template = HabitTemplate(
  id: 'h1',
  categoryName: 'Health & Fitness',
  name: 'Running',
  habitType: HabitType.positive,
  unitName: 'Kilometer',
  unitAbbreviation: 'km',
);

void main() {
  testWidgets('shows category, type and unit once each at 402dp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const Scaffold(
          body: SingleChildScrollView(
            child: HabitDetailHeader(template: _template),
          ),
        ),
      ),
    );

    for (final value in [
      'HEALTH & FITNESS',
      'Positive Habit',
      'Running',
      'Measured in Kilometer (km)',
    ]) {
      final text = find.text(value, findRichText: true);
      expect(text, findsOneWidget, reason: value);
      final paragraph = tester.renderObject<RenderParagraph>(text);
      expect(paragraph.didExceedMaxLines, isFalse, reason: value);
    }
    expect(find.byType(UiStatTile), findsNothing);
  });
}
