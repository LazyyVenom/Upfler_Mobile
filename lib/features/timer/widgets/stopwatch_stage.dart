import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_celebration_card.dart';
import 'package:upfler_mobile/features/timer/widgets/habit_attach_control.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/features/timer/widgets/timer_pill_button.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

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
          padding: const EdgeInsets.symmetric(
            horizontal: UiSpace.s6,
            vertical: UiSpace.s12,
          ),
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl3,
            border: Border.all(color: ui.border),
          ),
          child: Column(
            spacing: UiSpace.s8,
            children: [
              OdometerClock(totalSeconds: elapsed),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: UiSpace.s3,
                runSpacing: UiSpace.s3,
                children: [
                  TimerPillButton(
                    label: watch.isRunning
                        ? 'Pause'
                        : elapsed > 0
                        ? 'Resume'
                        : 'Start',
                    tone: watch.isRunning
                        ? TimerPillTone.neutral
                        : TimerPillTone.accent,
                    minWidth: 170,
                    icon: FaIcon(
                      watch.isRunning
                          ? FontAwesomeIcons.pause
                          : FontAwesomeIcons.play,
                      size: UiIconSize.md,
                      color: watch.isRunning ? ui.text : ui.accentContrast,
                    ),
                    onPressed: watch.isRunning
                        ? notifier.pause
                        : notifier.start,
                  ),
                  if (canReset)
                    TimerPillButton(
                      label: 'Reset',
                      tone: TimerPillTone.neutral,
                      icon: FaIcon(
                        FontAwesomeIcons.rotateLeft,
                        size: UiIconSize.sm,
                        color: ui.text,
                      ),
                      onPressed: notifier.reset,
                    ),
                ],
              ),
            ],
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: UiSpace.s2_5,
          runSpacing: UiSpace.s2_5,
          children: [
            HabitAttachControl(
              habits: habits,
              selectedHabitId: selectedId,
              onSelect: notifier.selectHabit,
            ),
            if (!watch.isRunning &&
                elapsed >= _minLogSeconds &&
                attached != null)
              TimerPillButton(
                label: 'Finish & Log ${elapsed ~/ 60}m',
                tone: TimerPillTone.success,
                icon: FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.sm,
                  color: ui.textInverse,
                ),
                onPressed: notifier.logAndReset,
              ),
            if (!watch.isRunning &&
                elapsed >= _minSaveSeconds &&
                selectedId == null)
              TimerPillButton(
                label: 'Save Session',
                tone: TimerPillTone.accent,
                icon: FaIcon(
                  FontAwesomeIcons.check,
                  size: UiIconSize.sm,
                  color: ui.accentContrast,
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
