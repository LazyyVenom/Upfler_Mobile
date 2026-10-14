import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/utils/relative_time.dart';

void main() {
  final now = DateTime.utc(2026, 10, 14, 12);

  String at(Duration ago, RelativeTimeStyle style, {String zone = 'UTC'}) {
    return formatRelativeTime(
      now.subtract(ago),
      now: now,
      timeZone: zone,
      style: style,
    );
  }

  group('focusHistory', () {
    const style = RelativeTimeStyle.focusHistory;

    test('uses Just now, minutes, hours', () {
      expect(at(const Duration(seconds: 30), style), 'Just now');
      expect(at(const Duration(minutes: 5), style), '5m ago');
      expect(at(const Duration(hours: 3), style), '3h ago');
    });

    test('says Yesterday between 24 and 48 hours back', () {
      expect(at(const Duration(hours: 25), style), 'Yesterday');
      expect(at(const Duration(hours: 47), style), 'Yesterday');
    });

    test('uses days up to a week, then month and day', () {
      expect(at(const Duration(hours: 49), style), '2d ago');
      expect(at(const Duration(days: 6), style), '6d ago');
      expect(at(const Duration(days: 10), style), 'Oct 4');
    });

    test('formats the absolute date in the profile zone', () {
      final instant = DateTime.utc(2026, 10, 1, 23, 30);
      expect(
        formatRelativeTime(
          instant,
          now: now,
          timeZone: 'Asia/Kolkata',
          style: style,
        ),
        'Oct 2',
      );
    });
  });

  group('feedPost', () {
    const style = RelativeTimeStyle.feedPost;

    test('uses Just now, minutes, hours and days within a week', () {
      expect(at(const Duration(seconds: 30), style), 'Just now');
      expect(at(const Duration(minutes: 5), style), '5m ago');
      expect(at(const Duration(hours: 3), style), '3h ago');
      expect(at(const Duration(hours: 25), style), '1d ago');
      expect(at(const Duration(days: 2), style), '2d ago');
    });

    test('never says Yesterday', () {
      expect(at(const Duration(hours: 30), style), isNot('Yesterday'));
    });

    test('falls back to month and day after a week', () {
      expect(at(const Duration(days: 10), style), 'Oct 4');
    });
  });

  group('notification', () {
    const style = RelativeTimeStyle.notification;

    test('uses now, minutes, hours and days like the website', () {
      expect(at(const Duration(seconds: 30), style), 'now');
      expect(at(const Duration(minutes: 5), style), '5m ago');
      expect(at(const Duration(hours: 3), style), '3h ago');
      expect(at(const Duration(days: 2), style), '2d ago');
    });

    test('shows a numeric date after a week', () {
      expect(at(const Duration(days: 10), style), '10/4/2026');
    });
  });

  group('customProgress', () {
    const style = RelativeTimeStyle.customProgress;

    test('uses Just now, minutes and hours within a day', () {
      expect(at(const Duration(seconds: 30), style), 'Just now');
      expect(at(const Duration(minutes: 5), style), '5m ago');
      expect(at(const Duration(hours: 3), style), '3h ago');
    });

    test('skips the day ladder and shows month and day', () {
      expect(at(const Duration(days: 2), style), 'Oct 12');
    });
  });
}
