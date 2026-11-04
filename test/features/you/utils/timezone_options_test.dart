import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/you/utils/timezone_options.dart';

void main() {
  test('common zones come first in the given order', () {
    final ids = timezoneOptions().map((option) => option.id).toList();
    expect(ids.take(commonTimezoneIds.length), commonTimezoneIds);
  });

  test('the rest follow alphabetically', () {
    final ids = timezoneOptions().map((option) => option.id).toList();
    final rest = ids.skip(commonTimezoneIds.length).toList();
    expect(rest, [...rest]..sort());
  });

  test('labels are friendly', () {
    final byId = {for (final o in timezoneOptions()) o.id: o.label};
    expect(byId['UTC'], 'UTC');
    expect(byId['Asia/Kolkata'], contains('IST'));
    expect(byId['Asia/Kolkata'], contains('India'));
    expect(byId['Asia/Kolkata'], endsWith('(Asia/Kolkata)'));
  });

  test('device zone resolves to a known id', () {
    final ids = timezoneOptions().map((option) => option.id);
    expect(ids, contains(deviceTimezoneId()));
  });

  test('timezoneOptionsFor keeps an unknown current value', () {
    expect(timezoneOptionsFor('Mars/Base').first.id, 'Mars/Base');
  });
}
