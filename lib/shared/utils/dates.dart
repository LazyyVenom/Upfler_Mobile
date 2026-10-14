import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

var _initialized = false;

void initTimeZones() {
  if (_initialized) {
    return;
  }
  tz_data.initializeTimeZones();
  _initialized = true;
}

tz.Location resolveTimeZone(String? name) {
  initTimeZones();
  if (name != null && name.isNotEmpty) {
    try {
      return tz.getLocation(name);
    } on tz.LocationNotFoundException {
      return tz.UTC;
    }
  }
  return tz.UTC;
}

String _pad(int value) => value.toString().padLeft(2, '0');

String dateKey(DateTime date) =>
    '${date.year}-${_pad(date.month)}-${_pad(date.day)}';

String dateKeyInTimeZone(DateTime instant, String? timeZone) {
  return dateKey(tz.TZDateTime.from(instant, resolveTimeZone(timeZone)));
}

DateTime inTimeZone(DateTime instant, String? timeZone) {
  return tz.TZDateTime.from(instant, resolveTimeZone(timeZone));
}

String todayKey(String? timeZone, {DateTime? now}) {
  return dateKeyInTimeZone(now ?? DateTime.now(), timeZone);
}

DateTime parseDateKey(String key) {
  final parts = key.split('-').map(int.parse).toList();
  return DateTime.utc(parts[0], parts[1], parts[2]);
}

String shiftDateKey(String key, int days) {
  return dateKey(parseDateKey(key).add(Duration(days: days)));
}

int daysBetweenKeys(String from, String to) {
  return parseDateKey(to).difference(parseDateKey(from)).inDays;
}

DateTime endOfDayInTimeZone(String key, String? timeZone) {
  final day = parseDateKey(key);
  return tz.TZDateTime(
    resolveTimeZone(timeZone),
    day.year,
    day.month,
    day.day,
    23,
    59,
    59,
  ).toUtc();
}
