import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/widgets/habit_attach_control.dart';

import '../../shared/widgets/test_app.dart';
import 'focus_test_support.dart';

Future<List<String?>> _pump(WidgetTester tester, {required bool any}) async {
  final selected = <String?>[];
  await tester.pumpWidget(
    testApp(
      home: HabitAttachControl(
        habits: [if (any) UserHabit.fromJson(habitJson())],
        selectedHabitId: any ? habitTemplateId : null,
        onSelect: selected.add,
      ),
    ),
  );
  return selected;
}

void main() {
  testWidgets('an attached habit detaches from the X or the picker', (
    tester,
  ) async {
    final selected = await _pump(tester, any: true);
    expect(find.text('Attached habit'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Detach habit'));
    expect(selected, [null]);

    await tester.tap(find.text('Deep work'));
    await tester.pumpAndSettle();
    expect(find.text('Attach habit'), findsOneWidget);
    await tester.tap(find.text('Deep work').last);
    await tester.pumpAndSettle();
    expect(selected, [null, null]);
  });

  testWidgets('the picker explains when no habit fits', (tester) async {
    await _pump(tester, any: false);
    await tester.tap(find.text('Attach Habit'));
    await tester.pumpAndSettle();
    expect(find.text('No habits measured in time'), findsOneWidget);
  });
}
