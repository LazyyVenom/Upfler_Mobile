import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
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
    final selectedId = watch.selectedHabitId;
    final attached = habits
        .where((habit) => habit.templateId == selectedId)
        .firstOrNull;
    final elapsed = watch.elapsedSeconds;
    final canReset = !watch.isRunning && elapsed > 0;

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
                    minWidth: 170,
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
                  if (canReset)
                    UiButton(
                      label: 'Reset',
                      variant: UiButtonVariant.outline,
                      shape: UiButtonShape.pill,
                      size: UiButtonSize.sm,
                      leftIcon: const FaIcon(
                        FontAwesomeIcons.rotateLeft,
                        size: UiIconSize.sm,
                      ),
                      onPressed: notifier.reset,
                    ),
                ],
              ),
            ],
          ),
        ),
        HabitAttachControl(
          habits: habits,
          selectedHabitId: selectedId,
          onSelect: notifier.selectHabit,
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: UiSpace.s2_5,
          runSpacing: UiSpace.s2_5,
          children: [
            if (!watch.isRunning &&
                elapsed >= _minLogSeconds &&
                attached != null)
              UiButton(
                label: 'Finish & Log ${elapsed ~/ 60}m',
                variant: UiButtonVariant.success,
                size: UiButtonSize.sm,
                weight: UiWeight.bold,
                radius: UiRadius.xl2,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.sm,
                ),
                onPressed: notifier.logAndReset,
              ),
            if (!watch.isRunning &&
                elapsed >= _minSaveSeconds &&
                selectedId == null)
              UiButton(
                label: 'Save Session',
                variant: UiButtonVariant.accent,
                size: UiButtonSize.sm,
                weight: UiWeight.bold,
                radius: UiRadius.xl2,
                leftIcon: const FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.sm,
                ),
                onPressed: notifier.reset,
              ),
          ],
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
