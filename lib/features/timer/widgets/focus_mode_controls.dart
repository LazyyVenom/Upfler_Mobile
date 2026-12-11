import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_timer_state.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_session_controls.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

const _minLogSeconds = 60;

int timerFocusedSeconds(FocusTimerState timer) {
  final planned = timer.durationMinutes * 60;
  return (planned - timer.timeLeftSeconds).clamp(0, planned);
}

double timerProgress(FocusTimerState timer) {
  final total = timer.durationMinutes * 60;
  if (total <= 0) {
    return 0;
  }
  return ((total - timer.timeLeftSeconds) / total).clamp(0.0, 1.0);
}

String timerEndPrompt(int focusedSeconds) =>
    focusedSeconds < focusMinRecordSeconds
    ? 'End without saving?'
    : 'Save ${formatDuration(focusedSeconds)} as a partial session?';

String stopwatchEndPrompt(int elapsedSeconds, String? habitName) {
  if (elapsedSeconds < focusMinRecordSeconds) {
    return 'End without saving?';
  }
  final amount = formatDuration(elapsedSeconds);
  return habitName != null
      ? 'Log $amount to $habitName?'
      : 'Save $amount to history?';
}

UserHabit? attachedHabit(WidgetRef ref, String? templateId) {
  if (templateId == null) {
    return null;
  }
  final habits = ref.watch(myHabitsProvider).value ?? const <UserHabit>[];
  return habits.where((habit) => habit.templateId == templateId).firstOrNull;
}

class TimerControls extends ConsumerWidget {
  const TimerControls({this.size = FocusControlsSize.md, super.key});

  final FocusControlsSize size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timer = ref.watch(focusTimerProvider);
    final notifier = ref.read(focusTimerProvider.notifier);
    final isBreak = timer.mode != FocusMode.focus;
    final started = timer.sessionStartedAt != null;
    final large = size == FocusControlsSize.lg;
    return FocusSessionControls(
      isRunning: timer.isRunning,
      startLabel: isBreak
          ? 'Start Break'
          : started
          ? 'Resume'
          : 'Start',
      startVariant: isBreak ? UiButtonVariant.success : UiButtonVariant.accent,
      onStart: notifier.start,
      onPause: notifier.pause,
      size: size,
      end: !isBreak && started
          ? FocusEndAction(
              prompt: timerEndPrompt(timerFocusedSeconds(timer)),
              onConfirm: notifier.end,
            )
          : null,
      children: [
        if (isBreak && !timer.isRunning)
          UiButton(
            label: 'Skip Break',
            variant: UiButtonVariant.outline,
            shape: UiButtonShape.pill,
            size: large ? UiButtonSize.md : UiButtonSize.sm,
            textSize: large ? null : UiTextSize.sm,
            leftIcon: FaIcon(
              FontAwesomeIcons.forward,
              size: UiIconSize.sm,
              color: ui.textMuted,
            ),
            onPressed: notifier.skipBreak,
          ),
      ],
    );
  }
}

class StopwatchControls extends ConsumerWidget {
  const StopwatchControls({
    this.size = FocusControlsSize.md,
    this.withEnd = false,
    super.key,
  });

  final FocusControlsSize size;
  final bool withEnd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watch = ref.watch(focusStopwatchProvider);
    final notifier = ref.read(focusStopwatchProvider.notifier);
    final attached = attachedHabit(ref, watch.selectedHabitId);
    final elapsed = watch.elapsedSeconds;
    final paused = !watch.isRunning && elapsed > 0;
    final canFinish =
        !withEnd &&
        !watch.isRunning &&
        (attached != null
            ? elapsed >= _minLogSeconds
            : elapsed >= focusMinRecordSeconds);
    return FocusSessionControls(
      isRunning: watch.isRunning,
      startLabel: elapsed > 0 ? 'Resume' : 'Start',
      onStart: notifier.start,
      onPause: notifier.pause,
      size: size,
      end: withEnd && elapsed > 0
          ? FocusEndAction(
              prompt: stopwatchEndPrompt(elapsed, attached?.name),
              onConfirm: notifier.logAndReset,
            )
          : null,
      children: [
        if (canFinish)
          UiButton(
            label: attached != null ? 'Finish & Log' : 'Finish',
            variant: UiButtonVariant.outline,
            shape: UiButtonShape.pill,
            leftIcon: const FaIcon(FontAwesomeIcons.check, size: UiIconSize.md),
            onPressed: attached != null ? notifier.logAndReset : notifier.reset,
          ),
        if (!withEnd && paused && !(canFinish && attached == null))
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
    );
  }
}
