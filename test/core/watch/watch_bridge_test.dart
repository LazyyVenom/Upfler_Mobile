import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';

const _channel = MethodChannel('upfler/watch');

TestDefaultBinaryMessenger get messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => messenger.setMockMethodCallHandler(_channel, null));

  test('setSession invokes channel with tokens and base url', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      return null;
    });

    await const MethodChannelWatchBridge().setSession(
      access: 'a',
      refresh: 'r',
      baseUrl: 'https://api.test',
    );

    expect(calls.single.method, 'setSession');
    expect(calls.single.arguments, {
      'access': 'a',
      'refresh': 'r',
      'baseUrl': 'https://api.test',
    });
  });

  test('clearSession invokes channel', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      return null;
    });

    await const MethodChannelWatchBridge().clearSession();

    expect(calls.single.method, 'clearSession');
  });

  test('isAvailable reports the native answer', () async {
    messenger.setMockMethodCallHandler(_channel, (call) async {
      return call.method == 'isAvailable';
    });

    expect(await const MethodChannelWatchBridge().isAvailable(), isTrue);
  });

  test('isAvailable is false without the native side', () async {
    messenger.setMockMethodCallHandler(_channel, (call) async {
      throw MissingPluginException();
    });

    expect(await const MethodChannelWatchBridge().isAvailable(), isFalse);
  });

  test('missing plugin is swallowed', () async {
    messenger.setMockMethodCallHandler(_channel, (call) async {
      throw MissingPluginException();
    });

    await const MethodChannelWatchBridge().setSession(
      access: 'a',
      refresh: 'r',
      baseUrl: 'https://api.test',
    );
    await const MethodChannelWatchBridge().clearSession();
  });

  test('platform error is swallowed', () async {
    messenger.setMockMethodCallHandler(_channel, (call) async {
      throw PlatformException(code: 'unavailable');
    });

    await const MethodChannelWatchBridge().setSession(
      access: 'a',
      refresh: 'r',
      baseUrl: 'https://api.test',
    );
    await const MethodChannelWatchBridge().clearSession();
  });

  test('only iOS talks to the watch', () async {
    expect(
      watchBridgeFor(TargetPlatform.iOS, web: false),
      isA<MethodChannelWatchBridge>(),
    );
    expect(
      watchBridgeFor(TargetPlatform.iOS, web: true),
      isA<UnsupportedWatchBridge>(),
    );
    final android = watchBridgeFor(TargetPlatform.android, web: false);
    expect(android, isA<UnsupportedWatchBridge>());
    expect(await android.isAvailable(), isFalse);
    await android.setSession(
      access: 'a',
      refresh: 'r',
      baseUrl: 'https://api.test',
    );
    await android.clearSession();
  });
}
