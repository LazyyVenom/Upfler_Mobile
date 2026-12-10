import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class WatchBridge {
  Future<bool> isAvailable();

  Future<void> setSession({
    required String access,
    required String refresh,
    required String baseUrl,
  });

  Future<void> clearSession();
}

class MethodChannelWatchBridge implements WatchBridge {
  const MethodChannelWatchBridge([
    this._channel = const MethodChannel('upfler/watch'),
  ]);

  final MethodChannel _channel;

  @override
  Future<bool> isAvailable() async {
    try {
      final available = await _channel
          .invokeMethod<bool>('isAvailable')
          .timeout(const Duration(seconds: 5), onTimeout: () => false);
      return available ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> setSession({
    required String access,
    required String refresh,
    required String baseUrl,
  }) async {
    try {
      await _channel.invokeMethod<void>('setSession', {
        'access': access,
        'refresh': refresh,
        'baseUrl': baseUrl,
      });
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  @override
  Future<void> clearSession() async {
    try {
      await _channel.invokeMethod<void>('clearSession');
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }
}

class UnsupportedWatchBridge implements WatchBridge {
  const UnsupportedWatchBridge();

  @override
  Future<bool> isAvailable() async => false;

  @override
  Future<void> setSession({
    required String access,
    required String refresh,
    required String baseUrl,
  }) async {}

  @override
  Future<void> clearSession() async {}
}

WatchBridge watchBridgeFor(TargetPlatform platform, {bool web = kIsWeb}) =>
    !web && platform == TargetPlatform.iOS
    ? const MethodChannelWatchBridge()
    : const UnsupportedWatchBridge();

final watchBridgeProvider = Provider<WatchBridge>(
  (ref) => watchBridgeFor(defaultTargetPlatform),
);
