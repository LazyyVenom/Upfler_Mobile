import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_fullscreen_shell.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_mode_controls.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_pet.dart';
import 'package:upfler_mobile/features/timer/widgets/focus_session_controls.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

String focusModeTitle(FocusMode mode) => switch (mode) {
  FocusMode.focus => 'Focus',
  FocusMode.shortBreak => 'Short break',
  FocusMode.longBreak => 'Long break',
};

class TimerFullscreenScreen extends ConsumerWidget {
  const TimerFullscreenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timer = ref.watch(focusTimerProvider);
    final status = focusPetStatusForTimer(timer);
    return FocusFullscreenShell(
      title: focusModeTitle(timer.mode),
      subtitle: attachedHabit(ref, timer.selectedHabitId)?.name,
      status: status,
      clockSeconds: timer.timeLeftSeconds,
      reserveHours: timer.durationMinutes * 60 >= 3600,
      progress: FocusFullscreenProgress(
        value: timerProgress(timer),
        color: timer.mode == FocusMode.focus ? ui.accent : ui.success,
      ),
      note: status == FocusPetStatus.complete ? 'Focus session complete' : null,
      controls: const TimerControls(size: FocusControlsSize.lg),
    );
  }
}

class StopwatchFullscreenScreen extends ConsumerWidget {
  const StopwatchFullscreenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watch = ref.watch(focusStopwatchProvider);
    return FocusFullscreenShell(
      title: 'Stopwatch',
      subtitle: attachedHabit(ref, watch.selectedHabitId)?.name,
      status: focusPetStatusForStopwatch(watch),
      clockSeconds: watch.elapsedSeconds,
      controls: const StopwatchControls(
        size: FocusControlsSize.lg,
        withEnd: true,
      ),
    );
  }
}
