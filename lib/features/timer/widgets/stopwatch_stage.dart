import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/timer_routes.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_companion.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_fullscreen_shell.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_mode_controls.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_pet.dart';
import 'package:upfler_mobile/features/timer/widgets/habit_attach_control.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

class StopwatchStage extends ConsumerWidget {
  const StopwatchStage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watch = ref.watch(focusStopwatchProvider);
    final notifier = ref.read(focusStopwatchProvider.notifier);
    final habits = ref.watch(myHabitsProvider).value ?? const <UserHabit>[];
    final pet = ref.watch(petsProvider.select((s) => s.primary));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        FocusClockCard(
          onExpand: () => context.push(focusModeLocation(FocusKind.stopwatch)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: UiSpace.s6,
            children: [
              OdometerClock(totalSeconds: watch.elapsedSeconds),
              const StopwatchControls(),
            ],
          ),
        ),
        if (pet != null)
          FocusCompanion(pet: pet, status: focusPetStatusForStopwatch(watch)),
        HabitAttachControl(
          habits: habits,
          selectedHabitId: watch.selectedHabitId,
          onSelect: notifier.selectHabit,
        ),
        if (watch.lastCelebration != null)
          FocusCelebrationCard(
            celebration: watch.lastCelebration!,
            onDismiss: notifier.dismissCelebration,
          ),
      ],
    );
  }
}
