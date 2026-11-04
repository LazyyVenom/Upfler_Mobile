import 'package:flutter/services.dart';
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

  TestWidgetsFlutterBinding.ensureInitialized();

  void mockPlatform(Future<Object?> Function() handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('flutter_timezone'),
          (call) => handler(),
        );
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('flutter_timezone'),
          null,
        );
  });

  test('device zone comes from the platform when known', () async {
    mockPlatform(() async => 'Asia/Tokyo');
    expect(await deviceTimezoneId(), 'Asia/Tokyo');
  });

  test('device zone falls back when the platform id is unknown', () async {
    mockPlatform(() async => 'Mars/Base');
    final ids = timezoneOptions().map((option) => option.id);
    expect(ids, contains(await deviceTimezoneId()));
  });

  test('device zone falls back when the platform throws', () async {
    mockPlatform(() async => throw PlatformException(code: 'fail'));
    expect(await deviceTimezoneId(), fallbackDeviceTimezoneId());
  });

  test('timezoneOptionsFor keeps an unknown current value', () {
    expect(timezoneOptionsFor('Mars/Base').first.id, 'Mars/Base');
  });
}
