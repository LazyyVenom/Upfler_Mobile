import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

void main() {
  test('date key follows the profile time zone', () {
    final instant = DateTime.utc(2026, 10, 13, 20, 30);
    expect(dateKeyInTimeZone(instant, 'Asia/Kolkata'), '2026-10-14');
    expect(dateKeyInTimeZone(instant, 'America/New_York'), '2026-10-13');
    expect(dateKeyInTimeZone(instant, 'Not/AZone'), '2026-10-13');
    expect(dateKeyInTimeZone(instant, null), '2026-10-13');
  });

  test('shifts and diffs date keys across month ends', () {
    expect(shiftDateKey('2026-10-31', 1), '2026-11-01');
    expect(shiftDateKey('2026-03-01', -1), '2026-02-28');
    expect(daysBetweenKeys('2026-10-01', '2026-10-14'), 13);
  });

  test('end of day is the last second of the local day', () {
    final end = endOfDayInTimeZone('2026-10-14', 'Asia/Kolkata');
    expect(end, DateTime.utc(2026, 10, 14, 18, 29, 59));
  });
}
