import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_refresh.dart';
import 'package:upfler_mobile/features/timer/data/focus_local_store.dart';
import 'package:upfler_mobile/features/timer/data/focus_repository.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/features/timer/models/focus_sessions_state.dart';
import 'package:upfler_mobile/features/timer/providers/focus_clock_provider.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_notice_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

const focusStatsDays = 1;
const _maxSessionAge = Duration(hours: 48);

class FocusSessionsController extends Notifier<FocusSessionsState> {
  int _epoch = 0;
  int _settingsSeq = 0;
  int _statsSeq = 0;
  bool _retrying = false;
  String? _username;
  final Set<String> _inFlight = {};

  @override
  FocusSessionsState build() {
    final username = ref.watch(currentUsernameProvider);
    _username = username;
    _epoch++;
    _settingsSeq++;
    _statsSeq++;
    _retrying = false;
    _inFlight.clear();
    return FocusSessionsState(
      pending: username == null
          ? const []
          : ref
                .read(focusLocalStoreProvider)
                .readPending(username, now: _nowUtc),
    );
  }

  FocusRepository get _repo => ref.read(focusRepositoryProvider);

  DateTime get _nowUtc => DateTime.fromMillisecondsSinceEpoch(
    ref.read(focusNowMsProvider)(),
    isUtc: true,
  );

  bool _stale(int startEpoch) => !ref.mounted || startEpoch != _epoch;

  Future<void> fetchSessions() async {
    final startEpoch = _epoch;
    state = state.copyWith(loading: true, sessionsError: null);
    await retryPending();
    if (_stale(startEpoch)) {
      return;
    }
    try {
      final sessions = await _repo.fetchSessions(limit: 100);
      if (_stale(startEpoch)) {
        return;
      }
      state = state.copyWith(sessions: sessions, loading: false);
    } on Object catch (error) {
      if (_stale(startEpoch)) {
        return;
      }
      state = state.copyWith(
        loading: false,
        sessionsError: isCancelled(error)
            ? null
            : apiErrorMessage(error, 'Failed to load sessions'),
      );
    }
  }

  Future<void> fetchSettings() async {
    final startEpoch = _epoch;
    try {
      final settings = await _repo.fetchSettings();
      if (!_stale(startEpoch)) {
        state = state.copyWith(settings: settings);
      }
    } on Object {
      return;
    }
  }

  Future<void> fetchStats() async {
    if (!ref.mounted) {
      return;
    }
    final startEpoch = _epoch;
    final seq = ++_statsSeq;
    final today = todayKey(ref.read(profileTimeZoneProvider));
    state = state.copyWith(statsLoading: true, statsError: null);
    try {
      final stats = await _repo.fetchStats(
        fromDate: _dayOf(shiftDateKey(today, 1 - focusStatsDays)),
        toDate: _dayOf(today),
      );
      if (_stale(startEpoch) || seq != _statsSeq) {
        return;
      }
      state = state.copyWith(stats: stats, statsLoading: false);
    } on Object catch (error) {
      if (_stale(startEpoch) || seq != _statsSeq) {
        return;
      }
      state = state.copyWith(
        statsLoading: false,
        statsError: isCancelled(error)
            ? null
            : apiErrorMessage(error, 'Failed to load focus stats'),
      );
    }
  }

  Future<void> saveSettings(
    FocusSettings Function(FocusSettings) change,
  ) async {
    final startEpoch = _epoch;
    if (state.settings == null) {
      await fetchSettings();
      if (_stale(startEpoch)) {
        return;
      }
    }
    final previous = state.settings;
    if (previous == null) {
      _notify('Failed to save settings');
      return;
    }
    final seq = ++_settingsSeq;
    final next = change(previous);
    final merged = next.copyWith(
      defaultTemplateId: _habitStillOwned(next.defaultTemplateId),
    );
    state = state.copyWith(settings: merged);
    try {
      final saved = await _putSettings(merged);
      if (_stale(startEpoch) || seq != _settingsSeq) {
        return;
      }
      state = state.copyWith(settings: saved);
    } on Object {
      if (_stale(startEpoch) || seq != _settingsSeq) {
        return;
      }
      state = state.copyWith(settings: previous);
      _notify('Failed to save settings');
    }
  }

  Future<FocusSessionResponse?> recordSession(
    FocusSessionCreate original, {
    bool silent = false,
  }) async {
    final startEpoch = _epoch;
    final input = _withoutStaleHabit(original);
    _savePending(_withPending(state.pending, input));
    _inFlight.add(input.clientSessionId);
    try {
      final res = await _repo.createSession(input);
      final planned = input.plannedSeconds;
      ref.track(AnalyticsEvents.focusSessionCompleted, {
        AnalyticsProps.mode: input.kind.name,
        AnalyticsProps.durationMin: (input.durationSeconds / 60).round(),
        AnalyticsProps.earlyStop:
            !input.completed ||
            (planned != null && input.durationSeconds < planned),
        AnalyticsProps.hasHabit: input.templateId != null,
      });
      if (_stale(startEpoch)) {
        return null;
      }
      _savePending(
        state.pending
            .where((p) => p.clientSessionId != input.clientSessionId)
            .toList(),
      );
      state = state.copyWith(
        sessions: [res, ...state.sessions.where((s) => s.id != res.id)],
      );
      unawaited(fetchStats());
      if (res.habitLogId != null) {
        unawaited(ref.read(myHabitsProvider.notifier).refresh());
      }
      _announceRewards(res.rewards);
      return res;
    } on Object catch (error) {
      if (_stale(startEpoch) || isCancelled(error)) {
        return null;
      }
      if (statusOf(error) == 404 && input.templateId != null) {
        return recordSession(
          input.copyWith(templateId: null, logToHabit: false),
          silent: silent,
        );
      }
      if (_isPermanentFailure(error) || _isExpired(input, _nowUtc)) {
        _savePending(
          state.pending
              .where((p) => p.clientSessionId != input.clientSessionId)
              .toList(),
        );
      }
      if (!silent) {
        _notify('Failed to save session');
      }
      return null;
    } finally {
      _inFlight.remove(input.clientSessionId);
    }
  }

  Future<void> retryPending() async {
    if (_retrying) {
      return;
    }
    _retrying = true;
    final startEpoch = _epoch;
    try {
      final queue = state.pending;
      final live = queue.where((p) => !_isExpired(p, _nowUtc)).toList();
      if (live.length != queue.length) {
        _savePending(live);
      }
      for (final input in live) {
        if (_stale(startEpoch)) {
          return;
        }
        if (_inFlight.contains(input.clientSessionId)) {
          continue;
        }
        await recordSession(input, silent: true);
      }
    } finally {
      _retrying = false;
    }
  }

  Future<void> deleteSession(String id) async {
    final startEpoch = _epoch;
    try {
      await _repo.deleteSession(id);
      if (_stale(startEpoch)) {
        return;
      }
      state = state.copyWith(
        sessions: state.sessions.where((s) => s.id != id).toList(),
      );
      unawaited(fetchStats());
      unawaited(ref.read(myHabitsProvider.notifier).refresh());
    } on Object {
      if (!_stale(startEpoch)) {
        _notify('Failed to delete session');
      }
    }
  }

  Future<FocusSettings> _putSettings(FocusSettings merged) async {
    try {
      return await _repo.updateSettings(merged);
    } on Object catch (error) {
      if (statusOf(error) != 404 || merged.defaultTemplateId == null) {
        rethrow;
      }
      return _repo.updateSettings(merged.copyWith(defaultTemplateId: null));
    }
  }

  void _savePending(List<FocusSessionCreate> pending) {
    state = state.copyWith(pending: pending);
    final username = _username;
    if (username == null) {
      return;
    }
    unawaited(
      ref.read(focusLocalStoreProvider).writePending(username, pending),
    );
  }

  String? _habitStillOwned(String? id) {
    return ownedHabitId(id, ref.read(myHabitsProvider).value);
  }

  FocusSessionCreate _withoutStaleHabit(FocusSessionCreate input) {
    final templateId = input.templateId;
    if (templateId == null || _habitStillOwned(templateId) != null) {
      return input;
    }
    return input.copyWith(templateId: null, logToHabit: false);
  }

  void _notify(String text) {
    ref
        .read(focusNoticesProvider.notifier)
        .push(text, icon: FontAwesomeIcons.circleExclamation);
  }

  void _announceRewards(RewardSummary? rewards) {
    if (rewards == null) {
      return;
    }
    refreshAfterRewards(ref, rewards);
    final empty =
        rewards.xp == 0 &&
        rewards.treats == 0 &&
        rewards.petXp == 0 &&
        !rewards.leveledUp;
    if (empty) {
      return;
    }
    ref.read(focusNoticesProvider.notifier).pushRewards(rewards);
  }
}

List<FocusSessionCreate> _withPending(
  List<FocusSessionCreate> pending,
  FocusSessionCreate input,
) {
  return [
    ...pending.where((p) => p.clientSessionId != input.clientSessionId),
    input,
  ];
}

bool _isPermanentFailure(Object error) {
  final status = statusOf(error);
  return status != null &&
      status >= 400 &&
      status < 500 &&
      status != 408 &&
      status != 429;
}

bool _isExpired(FocusSessionCreate input, DateTime now) {
  return now.difference(input.endedAt) > _maxSessionAge;
}

void trackHabitAttached(Ref ref, String? habitId, String? previous) {
  if (habitId == null || habitId == previous) {
    return;
  }
  ref.track(AnalyticsEvents.habitAttached, {
    AnalyticsProps.surface: AttachSurfaces.focus,
    AnalyticsProps.templateId: habitId,
  });
}

DateTime _dayOf(String key) => DateFormat('yyyy-MM-dd').parse(key);

final focusSessionsProvider =
    NotifierProvider<FocusSessionsController, FocusSessionsState>(
      FocusSessionsController.new,
    );
