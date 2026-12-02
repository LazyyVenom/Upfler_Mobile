import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_consistency_matrix.dart';

import '../../../shared/widgets/test_app.dart';

const _days = ['S', 'S', 'M', 'T', 'W', 'T', 'F', 'S', 'S', 'M'];

MultiHabitAnalyticsData _data() {
  HabitDayLog log(int i) => HabitDayLog(
    date: '2026-11-${21 + i}',
    dayLabel: _days[i],
    value: i == 7 ? 1 : (i.isEven ? 3 : 0),
    target: 3,
    percentage: i == 7 ? 33 : (i.isEven ? 100 : 0),
    isCompleted: i.isEven,
    hasLog: i.isEven || i == 7,
  );
  return MultiHabitAnalyticsData(
    rows: [
      for (final (index, name) in [
        'Deep Work Focus Block',
        'Daily Hydration',
        'Deep Code Review Session',
        'round lagao',
      ].indexed)
        MultiHabitRow(
          templateId: 't$index',
          name: name,
          unit: 'mins',
          targetType: TargetType.values.first,
          targetValue: 3,
          periodValue: 0,
          streak: 0,
          days: [for (var i = 0; i < 10; i++) log(i)],
          colorIndex: index,
        ),
    ],
    dailySynergy: [
      for (var i = 0; i < 10; i++)
        DailySynergy(
          date: '2026-11-${21 + i}',
          dayNumber: '${21 + i}',
          dayOfWeek: _days[i],
          completedCount: i == 4 ? 4 : 0,
          totalHabits: 4,
          percentage: i == 4 ? 100 : 0,
          isPerfectDay: i == 4,
        ),
    ],
    overallTodayRate: 0,
    todayCompletedCount: 0,
    totalHabitsCount: 4,
    pendingCount: 4,
  );
}

Future<void> _pump(WidgetTester tester, Size size, double textScale) async {
  tester.view.physicalSize = size * tester.view.devicePixelRatio;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(
        size: size,
        textScaler: TextScaler.linear(textScale),
      ),
      child: testApp(
        brightness: Brightness.dark,
        home: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: MultiHabitConsistencyMatrix(data: _data()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final (label, size) in [
    ('iPhone SE', const Size(375, 667)),
    ('iPhone 16 Pro', const Size(402, 874)),
    ('narrow', const Size(320, 640)),
  ]) {
    for (final scale in [1.0, 1.3]) {
      testWidgets('lays out without overflow on $label at ${scale}x text', (
        tester,
      ) async {
        await _pump(tester, size, scale);
        expect(tester.takeException(), isNull);

        final headers = [
          for (final day in ['21', '25', '30'])
            tester.getCenter(find.text(day)).dx,
        ];
        final firstRowCells = find.descendant(
          of: find.byType(MultiHabitConsistencyMatrix),
          matching: find.byWidgetPredicate(
            (w) => w is GestureDetector && w.onTap != null,
          ),
        );
        final cells = [
          for (final i in [0, 4, 9]) tester.getCenter(firstRowCells.at(i)).dx,
        ];
        for (var i = 0; i < headers.length; i++) {
          expect(headers[i], moreOrLessEquals(cells[i], epsilon: 0.5));
        }

        final card = tester.getRect(find.byType(MultiHabitConsistencyMatrix));
        for (final text in ['30', '100% Synergy', 'Completed']) {
          final rect = tester.getRect(find.text(text));
          expect(rect.right, lessThanOrEqualTo(card.right));
          expect(rect.bottom, lessThanOrEqualTo(card.bottom));
        }
        final hint = tester.getRect(
          find.text('Tap a cell to see the day details.'),
        );
        final legend = tester.getRect(find.text('Empty'));
        expect(legend.top, greaterThanOrEqualTo(hint.bottom));
      });
    }
  }
}
