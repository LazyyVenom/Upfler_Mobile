import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';

final _now = DateTime.utc(2026, 10, 14, 12);

void main() {
  test('dueDayOffset counts calendar days in the profile time zone', () {
    expect(dueDayOffset(DateTime.utc(2026, 10, 14, 20), 'UTC', now: _now), 0);
    expect(dueDayOffset(DateTime.utc(2026, 10, 15, 1), 'UTC', now: _now), 1);
    expect(
      dueDayOffset(DateTime.utc(2026, 10, 15, 1), 'Asia/Kolkata', now: _now),
      1,
    );
    expect(
      dueDayOffset(
        DateTime.utc(2026, 10, 13, 20),
        'America/New_York',
        now: _now,
      ),
      -1,
    );
  });

  test('getDueDateStatus labels today, tomorrow and overdue tasks', () {
    final today = getDueDateStatus(
      DateTime.utc(2026, 10, 14, 20),
      false,
      'UTC',
      now: _now,
    )!;
    expect(today.label, 'Today');
    expect(today.isToday, isTrue);
    expect(today.isOverdue, isFalse);

    final tomorrow = getDueDateStatus(
      DateTime.utc(2026, 10, 15, 20),
      false,
      'UTC',
      now: _now,
    )!;
    expect(tomorrow.label, 'Tomorrow');

    final overdue = getDueDateStatus(
      DateTime.utc(2026, 10, 11, 20),
      false,
      'UTC',
      now: _now,
    )!;
    expect(overdue.label, 'Overdue (Oct 11)');
    expect(overdue.isOverdue, isTrue);
  });

  test('completed tasks are never overdue and show a plain date', () {
    final done = getDueDateStatus(
      DateTime.utc(2026, 10, 11, 20),
      true,
      'UTC',
      now: _now,
    )!;
    expect(done.label, 'Oct 11');
    expect(done.isOverdue, isFalse);
    expect(getDueDateStatus(null, false, 'UTC', now: _now), isNull);
  });

  test('dueLabelForKey renders quick due keys', () {
    expect(dueLabelForKey('2026-10-14', 'UTC', now: _now), 'Today');
    expect(dueLabelForKey('2026-10-15', 'UTC', now: _now), 'Tomorrow');
    expect(dueLabelForKey('2026-10-21', 'UTC', now: _now), 'Oct 21');
  });
}
