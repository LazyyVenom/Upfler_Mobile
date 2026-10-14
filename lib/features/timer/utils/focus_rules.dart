import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

const defaultFocusSettings = FocusSettings(
  focusMinutes: 25,
  shortBreakMinutes: 5,
  longBreakMinutes: 15,
  longBreakInterval: 4,
  autoLog: true,
);

const focusPresetMinutes = [15, 25, 60];

FocusMode nextBreakMode(int sessionsCompleted, int longBreakInterval) {
  return sessionsCompleted % longBreakInterval == 0
      ? FocusMode.longBreak
      : FocusMode.shortBreak;
}

int focusMinutesFor(FocusSettings settings, FocusMode mode) {
  return switch (mode) {
    FocusMode.shortBreak => settings.shortBreakMinutes,
    FocusMode.longBreak => settings.longBreakMinutes,
    FocusMode.focus => settings.focusMinutes,
  };
}

String? ownedHabitId(String? id, List<UserHabit>? habits) {
  if (id == null || id.isEmpty) {
    return null;
  }
  if (habits == null) {
    return id;
  }
  return habits.any((habit) => habit.templateId == id) ? id : null;
}

final _timeUnitPatterns = [
  RegExp(r'^(min|mins|minute|minutes)$', caseSensitive: false),
  RegExp(r'^(h|hr|hrs|hour|hours)$', caseSensitive: false),
  RegExp(r'^(s|sec|secs|second|seconds)$', caseSensitive: false),
  RegExp(
    r'^(pomo|pomodoro|pomodoros|session|sessions|block|blocks)$',
    caseSensitive: false,
  ),
];

bool isTimeBasedHabit(UserHabit habit) {
  final labels = [
    habit.unitName,
    habit.unitAbbreviation,
  ].map((label) => (label ?? '').trim()).where((label) => label.isNotEmpty);
  return labels.any(
    (label) => _timeUnitPatterns.any((pattern) => pattern.hasMatch(label)),
  );
}

String formatDuration(int totalSeconds) {
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  if (hours > 0) {
    return minutes > 0 ? '${hours}h ${minutes}m' : '${hours}h';
  }
  if (minutes > 0) {
    return seconds > 0 ? '${minutes}m ${seconds}s' : '${minutes}m';
  }
  return '${seconds}s';
}

String formatTimeAgo(DateTime endedAt, DateTime now, String timeZone) {
  final diffSec = now.difference(endedAt).inSeconds;
  if (diffSec < 60) return 'Just now';
  if (diffSec < 3600) return '${diffSec ~/ 60}m ago';
  if (diffSec < 86400) return '${diffSec ~/ 3600}h ago';
  final yesterday = shiftDateKey(todayKey(timeZone, now: now), -1);
  if (dateKeyInTimeZone(endedAt, timeZone) == yesterday) return 'Yesterday';
  if (diffSec < 604800) return '${diffSec ~/ 86400}d ago';
  return DateFormat('MMM d').format(inTimeZone(endedAt, timeZone));
}
