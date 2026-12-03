import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';
import 'package:upfler_mobile/features/auth/models/token.dart';

abstract interface class WatchTokenStore {
  Future<String?> read();

  Future<void> write(String refresh);

  Future<void> delete();
}

class SecureWatchTokenStore implements WatchTokenStore {
  const SecureWatchTokenStore([this._storage = deviceOnlySecureStorage]);

  static const _key = 'watch_refresh_token';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> write(String refresh) =>
      _storage.write(key: _key, value: refresh);

  @override
  Future<void> delete() => _storage.delete(key: _key);
}

class WatchLink {
  WatchLink({required this.bridge, required this.store, required this.auth});

  final WatchBridge bridge;
  final WatchTokenStore store;
  final AuthRepository Function() auth;

  int _generation = 0;
  Future<void> _tail = Future.value();

  Future<void> link() async {
    final generation = _generation;
    try {
      if (!await bridge.isAvailable() || generation != _generation) {
        return;
      }
      final token = await auth().watchDeviceToken();
      await _serial(() => _apply(generation, token));
    } on Object {
      return;
    }
  }

  Future<void> unlink() {
    _generation += 1;
    return _serial(_unlink);
  }

  Future<void> _serial(Future<void> Function() op) {
    final next = _tail.then((_) => op());
    _tail = next.then((_) {}, onError: (Object _) {});
    return _tail;
  }

  Future<void> _apply(int generation, Token token) async {
    if (generation != _generation) {
      _revoke(token.refreshToken);
      return;
    }
    final previous = await _readStored();
    await store.write(token.refreshToken);
    await bridge.setSession(
      access: token.accessToken,
      refresh: token.refreshToken,
      baseUrl: Env.apiBaseUrl,
    );
    if (previous != null && previous != token.refreshToken) {
      _revoke(previous);
    }
  }

  Future<void> _unlink() async {
    final previous = await _readStored();
    await _quietly(store.delete);
    await _quietly(bridge.clearSession);
    if (previous != null) {
      _revoke(previous);
    }
  }

  Future<void> _quietly(Future<void> Function() op) async {
    try {
      await op();
    } on Object {
      return;
    }
  }

  Future<String?> _readStored() async {
    try {
      final value = await store.read();
      return value == null || value.isEmpty ? null : value;
    } on Object {
      return null;
    }
  }

  void _revoke(String refresh) {
    unawaited(auth().logout(refresh).then((_) {}, onError: (Object _) {}));
  }
}

final watchTokenStoreProvider = Provider<WatchTokenStore>(
  (ref) => const SecureWatchTokenStore(),
);

final watchLinkProvider = Provider<WatchLink>(
  (ref) => WatchLink(
    bridge: ref.watch(watchBridgeProvider),
    store: ref.watch(watchTokenStoreProvider),
    auth: () => ref.read(authRepositoryProvider),
  ),
);
