import 'package:timezone/timezone.dart' as tz;
import 'package:upfler_mobile/shared/utils/dates.dart';

List<String> timeZoneOptions(String current) {
  initTimeZones();
  final zones = tz.timeZoneDatabase.locations.keys.toList()..sort();
  if (current.isEmpty || zones.contains(current)) {
    return zones;
  }
  return [current, ...zones];
}
