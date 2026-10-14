import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_stopwatch_state.dart';
import 'package:upfler_mobile/features/timer/models/focus_timer_state.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

const focusTimerStorageKey = 'upfler-focus-timer';
const focusStopwatchStorageKey = 'upfler-focus-stopwatch';
String focusPendingStorageKeyFor(String username) =>
    'upfler-focus-pending:$username';

const _pendingMaxAge = Duration(hours: 48);

class FocusLocalStore {
  FocusLocalStore(this._prefs);

  final SharedPreferences _prefs;

  FocusTimerState? readTimer() {
    return _read(focusTimerStorageKey, FocusTimerState.fromJson);
  }

  Future<void> writeTimer(FocusTimerState state) {
    return _prefs.setString(focusTimerStorageKey, jsonEncode(state.toJson()));
  }

  Future<void> removeTimer() => _prefs.remove(focusTimerStorageKey);

  FocusStopwatchState? readStopwatch() {
    return _read(focusStopwatchStorageKey, FocusStopwatchState.fromJson);
  }

  Future<void> writeStopwatch(FocusStopwatchState state) {
    return _prefs.setString(
      focusStopwatchStorageKey,
      jsonEncode(state.toJson()),
    );
  }

  Future<void> removeStopwatch() => _prefs.remove(focusStopwatchStorageKey);

  List<FocusSessionCreate> readPending(String username, {DateTime? now}) {
    final cutoff = (now ?? DateTime.now().toUtc()).subtract(_pendingMaxAge);
    final decoded = _decode(focusPendingStorageKeyFor(username));
    if (decoded is! List) {
      return const [];
    }
    final pending = <FocusSessionCreate>[];
    for (final entry in decoded) {
      try {
        final session = FocusSessionCreate.fromJson(
          entry as Map<String, dynamic>,
        );
        if (session.endedAt.isAfter(cutoff)) {
          pending.add(session);
        }
      } on Object {
        continue;
      }
    }
    return pending;
  }

  Future<void> writePending(String username, List<FocusSessionCreate> pending) {
    final key = focusPendingStorageKeyFor(username);
    if (pending.isEmpty) {
      return _prefs.remove(key);
    }
    return _prefs.setString(
      key,
      jsonEncode([for (final s in pending) s.toJson()]),
    );
  }

  T? _read<T>(String key, T Function(Map<String, dynamic>) fromJson) {
    final decoded = _decode(key);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    try {
      return fromJson(decoded);
    } on Object {
      return null;
    }
  }

  Object? _decode(String key) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      return jsonDecode(raw);
    } on FormatException {
      return null;
    }
  }
}

final focusLocalStoreProvider = Provider<FocusLocalStore>(
  (ref) => FocusLocalStore(ref.watch(sharedPreferencesProvider)),
);
