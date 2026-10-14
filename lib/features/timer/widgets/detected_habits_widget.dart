import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_empty_state.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_panel.dart';
import 'package:upfler_mobile/features/timer/widgets/time_habit_tile.dart';

class DetectedHabitsWidget extends ConsumerWidget {
  const DetectedHabitsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(focusHabitsProvider);
    final selectedId = ref.watch(
      focusTimerProvider.select((s) => s.selectedHabitId),
    );
    final detected = (habitsAsync.value ?? const <UserHabit>[])
        .where(isTimeBasedHabit)
        .toList();

    final Widget body;
    if (habitsAsync.isLoading && detected.isEmpty) {
      body = const FocusEmptyState(message: 'Loading...');
    } else if (detected.isEmpty) {
      body = const FocusEmptyState(
        icon: FontAwesomeIcons.clock,
        message: 'No time-based habits detected.',
        detail: 'Add habits measured in minutes, hours, or seconds.',
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          for (final habit in detected)
            TimeHabitTile(
              habit: habit,
              selected: habit.templateId == selectedId,
              selectedLabel: 'Active',
              onTap: () => ref
                  .read(focusTimerProvider.notifier)
                  .selectHabit(
                    habit.templateId == selectedId ? null : habit.templateId,
                  ),
            ),
        ],
      );
    }

    return FocusPanel(
      heading: 'Focus Routines',
      count: detected.isEmpty ? null : '${detected.length}',
      child: body,
    );
  }
}
