import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class WatchBridge {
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

final watchBridgeProvider = Provider<WatchBridge>(
  (ref) => const MethodChannelWatchBridge(),
);
