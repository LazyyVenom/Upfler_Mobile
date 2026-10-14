import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';

import '../focus_test_support.dart';

UserHabit _habit(Map<String, dynamic> json) => UserHabit.fromJson(json);

void main() {
  test(
    'every long_break_interval-th completed session starts a long break',
    () {
      expect(nextBreakMode(1, 4), FocusMode.shortBreak);
      expect(nextBreakMode(3, 4), FocusMode.shortBreak);
      expect(nextBreakMode(4, 4), FocusMode.longBreak);
      expect(nextBreakMode(8, 4), FocusMode.longBreak);
    },
  );

  test('formats durations like the website', () {
    expect(formatDuration(45), '45s');
    expect(formatDuration(120), '2m');
    expect(formatDuration(125), '2m 5s');
    expect(formatDuration(3600), '1h');
    expect(formatDuration(3900), '1h 5m');
  });

  test('keeps a habit id only while the habit is still owned', () {
    final habits = [_habit(habitJson())];
    expect(ownedHabitId(habitTemplateId, habits), habitTemplateId);
    expect(ownedHabitId('someone-else', habits), isNull);
    expect(ownedHabitId('someone-else', null), 'someone-else');
    expect(ownedHabitId(null, habits), isNull);
  });

  test('detects time-based habits by unit name or abbreviation', () {
    expect(isTimeBasedHabit(_habit(habitJson())), isTrue);
    expect(
      isTimeBasedHabit(
        _habit(habitJson(unitName: 'pages', unitAbbreviation: 'pg')),
      ),
      isFalse,
    );
    expect(
      isTimeBasedHabit(
        _habit(habitJson(unitName: 'pomodoros', unitAbbreviation: '')),
      ),
      isTrue,
    );
  });

  test('formatTimeAgo says Yesterday by calendar day in the profile zone', () {
    final now = DateTime.utc(2026, 10, 13, 19);
    final endedAt = DateTime.utc(2026, 10, 12, 18, 40);
    expect(formatTimeAgo(endedAt, now, 'Asia/Kolkata'), 'Yesterday');
  });

  test('formatTimeAgo does not call a session two days back Yesterday', () {
    final now = DateTime.utc(2026, 10, 13, 19);
    final endedAt = DateTime.utc(2026, 10, 11, 12);
    expect(formatTimeAgo(endedAt, now, 'Asia/Kolkata'), isNot('Yesterday'));
  });

  test('formatTimeAgo formats old dates in the profile zone', () {
    final now = DateTime.utc(2026, 10, 14, 12);
    final endedAt = DateTime.utc(2026, 10, 1, 23, 30);
    expect(formatTimeAgo(endedAt, now, 'Asia/Kolkata'), 'Oct 2');
  });
}
