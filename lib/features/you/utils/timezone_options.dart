import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:upfler_mobile/shared/utils/dates.dart';

class TimezoneOption {
  const TimezoneOption({required this.id, required this.label});

  final String id;
  final String label;
}

const commonTimezoneIds = [
  'UTC',
  'Asia/Kolkata',
  'Europe/London',
  'America/New_York',
  'America/Los_Angeles',
  'Europe/Berlin',
  'Asia/Dubai',
  'Asia/Singapore',
  'Asia/Tokyo',
  'Australia/Sydney',
];

const _placeNames = {
  'Asia/Kolkata': 'India',
  'Europe/London': 'London',
  'America/New_York': 'New York',
  'America/Los_Angeles': 'Los Angeles',
  'Europe/Berlin': 'Berlin',
  'Asia/Dubai': 'Dubai',
  'Asia/Singapore': 'Singapore',
  'Asia/Tokyo': 'Tokyo',
  'Australia/Sydney': 'Sydney',
};

String _place(String id) {
  final known = _placeNames[id];
  if (known != null) {
    return known;
  }
  return id.split('/').last.replaceAll('_', ' ');
}

String _abbreviation(String id) {
  return tz.TZDateTime.now(tz.getLocation(id)).timeZone.abbreviation;
}

String timezoneLabel(String id) {
  initTimeZones();
  if (id == 'UTC') {
    return 'UTC';
  }
  return '${_abbreviation(id)} · ${_place(id)} ($id)';
}

String timezoneShortLabel(String id) {
  if (id.isEmpty) {
    return '';
  }
  initTimeZones();
  if (id == 'UTC') {
    return 'UTC';
  }
  try {
    return _abbreviation(id);
  } on Object {
    return id;
  }
}

List<TimezoneOption>? _cachedOptions;

List<TimezoneOption> timezoneOptions() => _cachedOptions ??= _buildOptions();

List<TimezoneOption> _buildOptions() {
  initTimeZones();
  final all = tz.timeZoneDatabase.locations.keys.toSet();
  final common = commonTimezoneIds.where(all.contains).toList();
  final rest = all.where((id) => !common.contains(id)).toList()..sort();
  return [
    for (final id in [...common, ...rest])
      TimezoneOption(id: id, label: timezoneLabel(id)),
  ];
}

Future<String> deviceTimezoneId() async {
  initTimeZones();
  try {
    final info = await FlutterTimezone.getLocalTimezone();
    final id = info.identifier;
    if (tz.timeZoneDatabase.locations.containsKey(id)) {
      return id;
    }
  } on Object {
    return fallbackDeviceTimezoneId();
  }
  return fallbackDeviceTimezoneId();
}

String fallbackDeviceTimezoneId() {
  initTimeZones();
  final now = DateTime.now();
  final name = now.timeZoneName;
  final offset = now.timeZoneOffset;
  final ids = [
    ...commonTimezoneIds,
    ...(tz.timeZoneDatabase.locations.keys.toList()..sort()),
  ];
  String? offsetMatch;
  for (final id in ids) {
    final local = tz.TZDateTime.now(tz.getLocation(id));
    if (local.timeZoneOffset != offset) {
      continue;
    }
    if (local.timeZone.abbreviation == name || id == name) {
      return id;
    }
    offsetMatch ??= id;
  }
  return offsetMatch ?? 'UTC';
}

List<TimezoneOption> timezoneOptionsFor(String current) {
  final options = timezoneOptions();
  if (current.isEmpty || options.any((option) => option.id == current)) {
    return options;
  }
  return [TimezoneOption(id: current, label: current), ...options];
}
