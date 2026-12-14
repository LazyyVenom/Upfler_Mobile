import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

const deviceOnlySecureStorage = FlutterSecureStorage(
  iOptions: IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  ),
);

const installMarkerKey = 'secure_storage_install_marker';

Future<void> clearSecureStorageOnFreshInstall(
  SharedPreferences prefs, [
  FlutterSecureStorage storage = deviceOnlySecureStorage,
]) async {
  if (prefs.getBool(installMarkerKey) ?? false) return;
  try {
    await storage.deleteAll();
  } on Object {
    return;
  }
  await prefs.setBool(installMarkerKey, true);
}

abstract interface class TokenStorage {
  Future<String?> readAccess();

  Future<String?> readRefresh();

  Future<void> save(String access, String refresh);

  Future<void> clear();
}

class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage([this._storage = deviceOnlySecureStorage]);

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  final FlutterSecureStorage _storage;

  Future<String?>? _access;
  Future<String?>? _refresh;

  @override
  Future<String?> readAccess() {
    final cached = _access;
    if (cached != null) return cached;
    final read = _storage.read(key: _accessKey);
    _access = read;
    read.then(
      (_) {},
      onError: (Object _) {
        if (identical(_access, read)) _access = null;
      },
    );
    return read;
  }

  @override
  Future<String?> readRefresh() {
    final cached = _refresh;
    if (cached != null) return cached;
    final read = _storage.read(key: _refreshKey);
    _refresh = read;
    read.then(
      (_) {},
      onError: (Object _) {
        if (identical(_refresh, read)) _refresh = null;
      },
    );
    return read;
  }

  @override
  Future<void> save(String access, String refresh) async {
    _access = Future.value(access);
    _refresh = Future.value(refresh);
    await Future.wait([
      _storage.write(key: _accessKey, value: access),
      _storage.write(key: _refreshKey, value: refresh),
    ]);
  }

  @override
  Future<void> clear() async {
    _access = Future.value();
    _refresh = Future.value();
    await Future.wait([
      _storage.delete(key: _accessKey),
      _storage.delete(key: _refreshKey),
    ]);
  }
}

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);
