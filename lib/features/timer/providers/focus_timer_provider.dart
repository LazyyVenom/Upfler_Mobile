import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/features/timer/models/focus_timer_state.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/celebration.dart';
import 'package:upfler_mobile/features/timer/utils/focus_clock.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';

const _tickInterval = Duration(milliseconds: 500);
const _minCustomMinutes = 1;
const _maxCustomMinutes = 180;

class FocusTimerController extends Notifier<FocusTimerState> {
  Timer? _ticker;
  int _epoch = 0;

  @override
  FocusTimerState build() {
    ref.watch(currentUsernameProvider);
    _epoch++;
    ref.onDispose(_stopTicker);
    ref.listen(focusSessionsProvider.select((s) => s.settings), (_, settings) {
      if (settings != null) {
        _applySettings(settings);
      }
    });
    ref.listen(myHabitsProvider, (_, next) {
      final habits = next.value;
      final selected = state.selectedHabitId;
      if (habits != null &&
          selected != null &&
          ownedHabitId(selected, habits) == null) {
        selectHabit(null);
      }
    });

    final restored = ref.read(focusLocalStoreProvider).readTimer();
    final initial =
        restored != null &&
            !(restored.isRunning && restored.targetEndTime == null)
        ? restored
        : _idleState(_settings);
    if (initial.isRunning) {
      Future.microtask(_resume);
    }
    return initial;
  }

  FocusSettings get _settings =>
      ref.read(focusSessionsProvider).settings ?? defaultFocusSettings;

  List<UserHabit> get _habits => ref.read(myHabitsProvider).value ?? const [];

  int get _now => ref.read(focusNowMsProvider)();

  void start() {
    if (state.isRunning) {
      return;
    }
    final now = _now;
    final freshSession = state.sessionStartedAt == null;
    state = state.copyWith(
      isRunning: true,
      targetEndTime: now + state.timeLeftSeconds * 1000,
      pausedAt: null,
      lastCompletedAt: null,
      sessionStartedAt: freshSession ? utcFromMs(now) : state.sessionStartedAt,
      clientSessionId: freshSession ? const Uuid().v4() : state.clientSessionId,
    );
    _persist();
    _startTicker();
    if (freshSession && state.mode == FocusMode.focus) {
      ref.track(AnalyticsEvents.focusSessionStarted, {
        AnalyticsProps.mode: FocusKind.timer.name,
        AnalyticsProps.hasHabit: state.selectedHabitId != null,
      });
    }
  }

  void pause() {
    final targetEnd = state.targetEndTime;
    if (!state.isRunning || targetEnd == null) {
      return;
    }
    final now = _now;
    state = state.copyWith(
      isRunning: false,
      targetEndTime: null,
      pausedAt: now,
      timeLeftSeconds: remainingSeconds(targetEndMs: targetEnd, nowMs: now),
    );
    _stopTicker();
    _persist();
  }

  void end() {
    if (state.mode != FocusMode.focus || state.sessionStartedAt == null) {
      return;
    }
    if (state.isRunning) {
      tick();
      if (state.sessionStartedAt == null) {
        return;
      }
    }
    final now = _now;
    final targetEnd = state.targetEndTime;
    final left = state.isRunning && targetEnd != null
        ? remainingSeconds(targetEndMs: targetEnd, nowMs: now)
        : state.timeLeftSeconds;
    final plannedSeconds = state.durationMinutes * 60;
    final focused = (plannedSeconds - left).clamp(0, plannedSeconds);
    final endedAt = state.isRunning ? now : (state.pausedAt ?? now);
    final startedAt = state.sessionStartedAt!;
    final clientSessionId = state.clientSessionId;
    final habitId = state.selectedHabitId;
    final logToHabit = state.autoLogOnComplete && habitId != null;
    state = _resetTo(FocusMode.focus);
    _persist();
    if (focused < focusMinRecordSeconds || clientSessionId == null) {
      return;
    }
    unawaited(
      _record(
        FocusSessionCreate(
          kind: FocusKind.timer,
          mode: FocusMode.focus,
          templateId: habitId,
          plannedSeconds: plannedSeconds,
          durationSeconds: focused,
          startedAt: startedAt,
          endedAt: utcFromMs(endedAt),
          completed: false,
          logToHabit: logToHabit,
          clientSessionId: clientSessionId,
        ),
      ),
    );
  }

  void skipBreak() {
    if (state.mode == FocusMode.focus) {
      return;
    }
    state = _resetTo(FocusMode.focus);
    _persist();
  }

  void setCustomMinutes(int minutes) {
    if (state.sessionStartedAt != null) {
      return;
    }
    final clamped = minutes.clamp(_minCustomMinutes, _maxCustomMinutes);
    state = _resetTo(FocusMode.focus)
        .copyWith(durationMinutes: clamped, timeLeftSeconds: clamped * 60);
    _persist();
    unawaited(
      ref
          .read(focusSessionsProvider.notifier)
          .saveSettings((s) => s.copyWith(focusMinutes: clamped)),
    );
  }

  void selectHabit(String? habitId) {
    trackHabitAttached(ref, habitId, state.selectedHabitId);
    state = state.copyWith(selectedHabitId: habitId);
    _persist();
    unawaited(
      ref
          .read(focusSessionsProvider.notifier)
          .saveSettings((s) => s.copyWith(defaultTemplateId: habitId)),
    );
  }

  void dismissCelebration() {
    state = state.copyWith(lastCelebration: null);
  }

  void tick() {
    final targetEnd = state.targetEndTime;
    if (!state.isRunning || targetEnd == null) {
      return;
    }
    final remaining = remainingSeconds(targetEndMs: targetEnd, nowMs: _now);
    if (remaining > 0) {
      if (remaining != state.timeLeftSeconds) {
        state = state.copyWith(timeLeftSeconds: remaining);
      }
      return;
    }
    _complete(targetEnd);
  }

  void _resume() {
    if (!ref.mounted || !state.isRunning) {
      return;
    }
    _startTicker();
    tick();
  }

  void _complete(int targetEnd) {
    _stopTicker();
    if (state.mode != FocusMode.focus) {
      state = _resetTo(FocusMode.focus);
      _persist();
      return;
    }
    final settings = _settings;
    final durationSeconds = state.durationMinutes * 60;
    final clientSessionId = state.clientSessionId;
    final habitId = state.selectedHabitId;
    final logToHabit = state.autoLogOnComplete && habitId != null;
    final nextSessions = state.sessionsCompleted + 1;
    final nextMode = nextBreakMode(nextSessions, settings.longBreakInterval);
    final nextDuration = focusMinutesFor(settings, nextMode);
    state = state.copyWith(
      mode: nextMode,
      durationMinutes: nextDuration,
      timeLeftSeconds: nextDuration * 60,
      isRunning: false,
      targetEndTime: null,
      pausedAt: null,
      lastCompletedAt: targetEnd,
      sessionsCompleted: nextSessions,
      sessionStartedAt: null,
      clientSessionId: null,
    );
    _persist();
    if (clientSessionId == null) {
      return;
    }
    unawaited(
      _record(
        FocusSessionCreate(
          kind: FocusKind.timer,
          mode: FocusMode.focus,
          templateId: habitId,
          plannedSeconds: durationSeconds,
          durationSeconds: durationSeconds,
          startedAt: utcFromMs(targetEnd - durationSeconds * 1000),
          endedAt: utcFromMs(targetEnd),
          completed: true,
          logToHabit: logToHabit,
          clientSessionId: clientSessionId,
        ),
      ),
    );
  }

  Future<void> _record(FocusSessionCreate body) async {
    final epoch = _epoch;
    final res = await ref
        .read(focusSessionsProvider.notifier)
        .recordSession(body);
    if (res == null || !ref.mounted || epoch != _epoch) {
      return;
    }
    final celebration = buildCelebration(res, _habits);
    if (celebration != null) {
      state = state.copyWith(lastCelebration: celebration);
    }
  }

  FocusTimerState _resetTo(FocusMode mode) {
    final minutes = focusMinutesFor(_settings, mode);
    _stopTicker();
    return state.copyWith(
      mode: mode,
      durationMinutes: minutes,
      timeLeftSeconds: minutes * 60,
      isRunning: false,
      targetEndTime: null,
      pausedAt: null,
      lastCompletedAt: null,
      sessionStartedAt: null,
      clientSessionId: null,
    );
  }

  FocusTimerState _idleState(FocusSettings settings) {
    final minutes = focusMinutesFor(settings, FocusMode.focus);
    return FocusTimerState(
      durationMinutes: minutes,
      timeLeftSeconds: minutes * 60,
      autoLogOnComplete: settings.autoLog,
      selectedHabitId: ownedHabitId(
        settings.defaultTemplateId,
        ref.read(myHabitsProvider).value,
      ),
    );
  }

  void _applySettings(FocusSettings settings) {
    var next = state.copyWith(
      autoLogOnComplete: settings.autoLog,
      selectedHabitId: ownedHabitId(
        settings.defaultTemplateId,
        ref.read(myHabitsProvider).value,
      ),
    );
    if (!next.isRunning && next.sessionStartedAt == null) {
      final minutes = focusMinutesFor(settings, next.mode);
      next = next.copyWith(
        durationMinutes: minutes,
        timeLeftSeconds: minutes * 60,
      );
    }
    state = next;
    _persist();
  }

  void _persist() {
    final store = ref.read(focusLocalStoreProvider);
    final current = state;
    final keep =
        current.isRunning ||
        current.clientSessionId != null ||
        current.mode != FocusMode.focus ||
        current.sessionsCompleted > 0;
    if (keep) {
      unawaited(
        store.writeTimer(
          current.copyWith(
            timeLeftSeconds: current.isRunning ? 0 : current.timeLeftSeconds,
          ),
        ),
      );
    } else {
      unawaited(store.removeTimer());
    }
  }

  void _startTicker() {
    _ticker ??= Timer.periodic(_tickInterval, (_) => tick());
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }
}

final focusTimerProvider =
    NotifierProvider<FocusTimerController, FocusTimerState>(
      FocusTimerController.new,
    );
