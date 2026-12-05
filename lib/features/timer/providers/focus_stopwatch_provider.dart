import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_stopwatch_state.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/celebration.dart';
import 'package:upfler_mobile/features/timer/utils/focus_clock.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';

const _tickInterval = Duration(milliseconds: 500);
const _minRecordSeconds = 10;

class FocusStopwatchController extends Notifier<FocusStopwatchState> {
  Timer? _ticker;
  int _epoch = 0;

  @override
  FocusStopwatchState build() {
    ref.watch(currentUsernameProvider);
    _epoch++;
    ref.onDispose(_stopTicker);
    ref.listen(focusHabitsProvider, (_, next) {
      final habits = next.value;
      final selected = state.selectedHabitId;
      if (habits != null &&
          selected != null &&
          ownedHabitId(selected, habits) == null) {
        selectHabit(null);
      }
    });

    final restored = ref.read(focusLocalStoreProvider).readStopwatch();
    final initial =
        restored != null && !(restored.isRunning && restored.startTime == null)
        ? restored
        : const FocusStopwatchState();
    if (initial.isRunning) {
      Future.microtask(_resume);
    }
    return initial.copyWith(elapsedSeconds: _elapsedSecondsOf(initial, _now));
  }

  List<UserHabit> get _habits =>
      ref.read(focusHabitsProvider).value ?? const [];

  int get _now => ref.read(focusNowMsProvider)();

  void start() {
    if (state.isRunning) {
      return;
    }
    final freshSession = state.clientSessionId == null;
    state = state.copyWith(
      isRunning: true,
      startTime: _now - state.elapsedMs,
      pausedAt: null,
      clientSessionId: state.clientSessionId ?? const Uuid().v4(),
    );
    _persist();
    _startTicker();
    if (freshSession) {
      ref.track(AnalyticsEvents.focusSessionStarted, {
        AnalyticsProps.mode: FocusKind.stopwatch.name,
        AnalyticsProps.hasHabit: state.selectedHabitId != null,
      });
    }
  }

  void pause() {
    if (!state.isRunning) {
      return;
    }
    final now = _now;
    final elapsedMs = _currentElapsedMs(now);
    state = state.copyWith(
      isRunning: false,
      startTime: null,
      pausedAt: now,
      elapsedMs: elapsedMs,
      elapsedSeconds: elapsedMs ~/ 1000,
    );
    _stopTicker();
    _persist();
  }

  void reset() {
    final session = _takeSession();
    state = _cleared();
    _persist();
    if (session.seconds >= _minRecordSeconds &&
        session.clientSessionId != null) {
      unawaited(_record(session, logToHabit: false));
    }
  }

  Future<void> logAndReset() async {
    final session = _takeSession();
    state = _cleared();
    _persist();
    if (session.seconds < _minRecordSeconds ||
        session.clientSessionId == null) {
      return;
    }
    final epoch = _epoch;
    final res = await _record(session, logToHabit: session.templateId != null);
    if (res == null || !ref.mounted || epoch != _epoch) {
      return;
    }
    final celebration = buildCelebration(res, _habits);
    if (celebration != null) {
      state = state.copyWith(lastCelebration: celebration);
    }
  }

  void selectHabit(String? habitId) {
    trackHabitAttached(ref, habitId, state.selectedHabitId);
    state = state.copyWith(selectedHabitId: habitId);
    _persist();
  }

  void dismissCelebration() {
    state = state.copyWith(lastCelebration: null);
  }

  void tick() {
    if (!state.isRunning || state.startTime == null) {
      return;
    }
    final seconds = _currentElapsedMs(_now) ~/ 1000;
    if (seconds != state.elapsedSeconds) {
      state = state.copyWith(elapsedSeconds: seconds);
    }
  }

  void _resume() {
    if (!ref.mounted || !state.isRunning) {
      return;
    }
    _startTicker();
    tick();
  }

  int _currentElapsedMs(int now) {
    return stopwatchElapsedMs(
      isRunning: state.isRunning,
      startTimeMs: state.startTime,
      elapsedMs: state.elapsedMs,
      nowMs: now,
    );
  }

  int _elapsedSecondsOf(FocusStopwatchState s, int now) {
    return stopwatchElapsedMs(
          isRunning: s.isRunning,
          startTimeMs: s.startTime,
          elapsedMs: s.elapsedMs,
          nowMs: now,
        ) ~/
        1000;
  }

  _StopwatchSnapshot _takeSession() {
    final now = _now;
    final elapsedMs = _currentElapsedMs(now);
    return _StopwatchSnapshot(
      seconds: elapsedMs ~/ 1000,
      endedAtMs: state.isRunning ? now : (state.pausedAt ?? now),
      templateId: state.selectedHabitId,
      clientSessionId: state.clientSessionId,
    );
  }

  FocusStopwatchState _cleared() {
    _stopTicker();
    return state.copyWith(
      elapsedMs: 0,
      elapsedSeconds: 0,
      isRunning: false,
      startTime: null,
      pausedAt: null,
      clientSessionId: null,
    );
  }

  Future<FocusSessionResponse?> _record(
    _StopwatchSnapshot session, {
    required bool logToHabit,
  }) {
    final seconds = session.seconds;
    return ref
        .read(focusSessionsProvider.notifier)
        .recordSession(
          FocusSessionCreate(
            kind: FocusKind.stopwatch,
            mode: FocusMode.focus,
            templateId: session.templateId,
            durationSeconds: seconds,
            startedAt: utcFromMs(session.endedAtMs - seconds * 1000),
            endedAt: utcFromMs(session.endedAtMs),
            completed: true,
            logToHabit: logToHabit,
            clientSessionId: session.clientSessionId!,
          ),
        );
  }

  void _persist() {
    final store = ref.read(focusLocalStoreProvider);
    if (state.clientSessionId == null) {
      unawaited(store.removeStopwatch());
      return;
    }
    unawaited(store.writeStopwatch(state));
  }

  void _startTicker() {
    _ticker ??= Timer.periodic(_tickInterval, (_) => tick());
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }
}

class _StopwatchSnapshot {
  const _StopwatchSnapshot({
    required this.seconds,
    required this.endedAtMs,
    required this.templateId,
    required this.clientSessionId,
  });

  final int seconds;
  final int endedAtMs;
  final String? templateId;
  final String? clientSessionId;
}

final focusStopwatchProvider =
    NotifierProvider<FocusStopwatchController, FocusStopwatchState>(
      FocusStopwatchController.new,
    );
