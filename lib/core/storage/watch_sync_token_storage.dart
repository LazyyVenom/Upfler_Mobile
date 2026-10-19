import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';

class WatchSyncTokenStorage implements TokenStorage {
  const WatchSyncTokenStorage(this._inner, this._bridge);

  final TokenStorage _inner;
  final WatchBridge _bridge;

  @override
  Future<String?> readAccess() => _inner.readAccess();

  @override
  Future<String?> readRefresh() => _inner.readRefresh();

  @override
  Future<void> save(String access, String refresh) async {
    await _inner.save(access, refresh);
    try {
      await _bridge.setSession(
        access: access,
        refresh: refresh,
        baseUrl: Env.apiBaseUrl,
      );
    } on Object {
      return;
    }
  }

  @override
  Future<void> clear() async {
    await _inner.clear();
    try {
      await _bridge.clearSession();
    } on Object {
      return;
    }
  }
}
