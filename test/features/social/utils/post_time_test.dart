import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/social/utils/post_time.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

void main() {
  final now = DateTime(2026, 10, 14, 12);

  test('uses short relative labels within a week', () {
    expect(
      formatRelativePostTime(
        now.subtract(const Duration(seconds: 30)),
        now: now,
        timeZone: 'UTC',
      ),
      'Just now',
    );
    expect(
      formatRelativePostTime(
        now.subtract(const Duration(minutes: 5)),
        now: now,
        timeZone: 'UTC',
      ),
      '5m ago',
    );
    expect(
      formatRelativePostTime(
        now.subtract(const Duration(hours: 3)),
        now: now,
        timeZone: 'UTC',
      ),
      '3h ago',
    );
    expect(
      formatRelativePostTime(
        now.subtract(const Duration(days: 2)),
        now: now,
        timeZone: 'UTC',
      ),
      '2d ago',
    );
  });

  test('falls back to a month and day after a week', () {
    final old = now.subtract(const Duration(days: 10));
    expect(
      formatRelativePostTime(old, now: now, timeZone: 'UTC'),
      DateFormat.MMMd().format(inTimeZone(old, 'UTC')),
    );
  });
}
