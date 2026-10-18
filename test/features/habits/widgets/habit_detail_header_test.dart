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
  testWidgets('info tiles show full values at 402dp without truncation', (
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

    for (final value in ['Health & Fitness', 'Kilometer (km)', 'Positive']) {
      final paragraph = tester.renderObject<RenderParagraph>(find.text(value));
      expect(paragraph.didExceedMaxLines, isFalse, reason: value);
    }

    expect(find.byType(UiStatTile), findsNWidgets(3));
    final tileRects = [
      for (final label in ['Category', 'Unit of Measure', 'Habit Type'])
        tester.getRect(
          find
              .ancestor(of: find.text(label), matching: find.byType(Container))
              .first,
        ),
    ];
    for (final rect in tileRects.skip(1)) {
      expect(rect.width, tileRects.first.width);
      expect(rect.height, tileRects.first.height);
    }
  });
}
