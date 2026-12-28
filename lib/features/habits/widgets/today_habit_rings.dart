import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_announcer.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_icon_helper.dart';
import 'package:upfler_mobile/features/habits/utils/habit_log_undo.dart';
import 'package:upfler_mobile/features/habits/widgets/first_habit_list.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_habit_ring.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

bool isHabitDone(UserHabit habit) =>
    habit.targetValue > 0 ? habit.value >= habit.targetValue : habit.value > 0;

bool isBooleanHabit(UserHabit habit) => habit.targetValue <= 1;

double habitProgress(UserHabit habit) {
  if (isHabitDone(habit)) return 1;
  if (habit.targetValue <= 0) return 0;
  return (habit.value / habit.targetValue).clamp(0.0, 1.0);
}

List<UserHabit> ringOrder(List<UserHabit> habits) => [
  for (final habit in habits)
    if (!isHabitDone(habit)) habit,
  for (final habit in habits)
    if (isHabitDone(habit)) habit,
];

class TodayHabitRings extends ConsumerStatefulWidget {
  const TodayHabitRings({super.key});

  @override
  ConsumerState<TodayHabitRings> createState() => _TodayHabitRingsState();
}

class _TodayHabitRingsState extends ConsumerState<TodayHabitRings> {
  final Set<String> _pending = {};

  Future<void> _onTap(UserHabit habit, BuildContext source) async {
    if (!isBooleanHabit(habit) || isHabitDone(habit)) {
      await showHabitLogSheet(context, habit, quick: true);
      return;
    }
    if (!_pending.add(habit.templateId)) return;
    final target = habit.targetValue > 0 ? habit.targetValue : 1.0;
    final daily = habit.targetType == TargetType.daily;
    final notifier = ref.read(myHabitsProvider.notifier);
    final toast = UiToast.of(context);
    try {
      final response = await notifier.logProgress(
        HabitLogCreate(
          templateId: habit.templateId,
          value: daily ? target : target - habit.value,
          date: todayKey(ref.read(profileTimeZoneProvider)),
          mode: daily ? LogMode.set : LogMode.increment,
        ),
        source: HabitLogSource.ring,
      );
      if (mounted) {
        announceRewardsAndSyncXp(
          source.mounted ? source : context,
          ref,
          response.rewards,
        );
      }
      undoHabitLogToast(
        toast,
        notifier,
        response.id,
        templateId: habit.templateId,
      );
    } on Object catch (error) {
      if (mounted && !isCancelled(error)) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Failed to log habit'));
      }
    } finally {
      _pending.remove(habit.templateId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(myHabitsProvider);
    final list = habits.value;
    if (list == null) {
      return habits.isLoading
          ? const Padding(
              padding: EdgeInsets.only(top: UiSpace.s2),
              child: UiSkeletonRingRow(),
            )
          : const SizedBox.shrink();
    }
    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s2,
          UiSpace.s4,
          UiSpace.s4,
        ),
        child: FirstHabitList(),
      );
    }
    final ordered = ringOrder(list);
    return SizedBox(
      height: UiHabitRing.ringSize + UiSpace.s10,
      child: ListView.separated(
        key: const Key('today-habit-rings'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: UiSpace.s4,
          vertical: UiSpace.s2,
        ),
        itemCount: ordered.length,
        separatorBuilder: (_, _) => const SizedBox(width: UiSpace.s2),
        itemBuilder: (context, index) {
          final habit = ordered[index];
          return Builder(
            key: ValueKey(habit.templateId),
            builder: (ringContext) => UiHabitRing(
              icon: habitIconFor(habit.name),
              label: habit.name,
              progress: habitProgress(habit),
              done: isHabitDone(habit),
              onTap: () => _onTap(habit, ringContext),
              onLongPress: () =>
                  context.push(tabPath(context, 'habits/${habit.templateId}')),
            ),
          );
        },
      ),
    );
  }
}
