import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/pets/providers/pets_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_companion.dart';
import 'package:upfler_mobile/features/timer/widgets/habit_attach_control.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

const _minLogSeconds = 60;
const _minSaveSeconds = 10;

class StopwatchStage extends ConsumerWidget {
  const StopwatchStage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final watch = ref.watch(focusStopwatchProvider);
    final notifier = ref.read(focusStopwatchProvider.notifier);
    final habits = ref.watch(focusHabitsProvider).value ?? const <UserHabit>[];
    final pet = ref.watch(petsProvider.select((s) => s.primary));
    final selectedId = watch.selectedHabitId;
    final attached = habits
        .where((habit) => habit.templateId == selectedId)
        .firstOrNull;
    final elapsed = watch.elapsedSeconds;
    final canReset = !watch.isRunning && elapsed > 0;
    final canFinish =
        !watch.isRunning &&
        (attached != null
            ? elapsed >= _minLogSeconds
            : elapsed >= _minSaveSeconds);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s5,
            vertical: UiSpace.s8,
          ),
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl3,
            border: Border.all(color: ui.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: UiSpace.s6,
            children: [
              OdometerClock(totalSeconds: elapsed),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  UiButton(
                    label: watch.isRunning
                        ? 'Pause'
                        : elapsed > 0
                        ? 'Resume'
                        : 'Start',
                    variant: watch.isRunning
                        ? UiButtonVariant.outline
                        : UiButtonVariant.accent,
                    shape: UiButtonShape.pill,
                    minWidth: 140,
                    leftIcon: FaIcon(
                      watch.isRunning
                          ? FontAwesomeIcons.pause
                          : FontAwesomeIcons.play,
                      size: UiIconSize.md,
                    ),
                    onPressed: watch.isRunning
                        ? notifier.pause
                        : notifier.start,
                  ),
                  if (canFinish)
                    UiButton(
                      label: attached != null ? 'Finish & Log' : 'Finish',
                      variant: UiButtonVariant.outline,
                      shape: UiButtonShape.pill,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.check,
                        size: UiIconSize.md,
                      ),
                      onPressed: attached != null
                          ? notifier.logAndReset
                          : notifier.reset,
                    ),
                  if (canReset && !(canFinish && attached == null))
                    UiButton(
                      label: 'Reset',
                      variant: UiButtonVariant.outline,
                      shape: UiButtonShape.pill,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.rotateLeft,
                        size: UiIconSize.md,
                      ),
                      onPressed: notifier.reset,
                    ),
                ],
              ),
            ],
          ),
        ),
        if (pet != null) FocusCompanion(pet: pet, running: watch.isRunning),
        HabitAttachControl(
          habits: habits,
          selectedHabitId: selectedId,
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
