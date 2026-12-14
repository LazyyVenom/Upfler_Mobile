import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/core/storage/token_storage.dart';

class _Keychain implements FlutterSecureStorage {
  final values = <String, String>{};
  final reads = <String>[];
  final pendingWrites = <Completer<void>>[];

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    reads.add(key);
    return values[key];
  }

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) {
    final done = Completer<void>();
    pendingWrites.add(done);
    return done.future.then((_) => values[key] = value!);
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    values.remove(key);
  }

  @override
  Future<void> deleteAll({
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    deleteAllCalls++;
    if (failDeleteAll) throw StateError('keychain unavailable');
    values.clear();
  }

  int deleteAllCalls = 0;
  bool failDeleteAll = false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('reads hit the keychain once and then come from memory', () async {
    final keychain = _Keychain()..values['access_token'] = 'a';
    final storage = SecureTokenStorage(keychain);

    expect(await storage.readAccess(), 'a');
    expect(await storage.readAccess(), 'a');
    expect(await storage.readAccess(), 'a');
    expect(keychain.reads, ['access_token']);
  });

  test('both tokens are written in parallel and readable at once', () async {
    final keychain = _Keychain();
    final storage = SecureTokenStorage(keychain);

    final saving = storage.save('a', 'r');
    await Future<void>.delayed(Duration.zero);
    expect(keychain.pendingWrites, hasLength(2));
    expect(await storage.readAccess(), 'a');
    expect(await storage.readRefresh(), 'r');

    for (final write in keychain.pendingWrites) {
      write.complete();
    }
    await saving;
    expect(keychain.values, {'access_token': 'a', 'refresh_token': 'r'});
    expect(keychain.reads, isEmpty);
  });

  test('clear forgets the cached tokens', () async {
    final keychain = _Keychain()..values['access_token'] = 'a';
    final storage = SecureTokenStorage(keychain);
    await storage.readAccess();

    await storage.clear();
    expect(await storage.readAccess(), isNull);
    expect(await storage.readRefresh(), isNull);
  });

  group('clearSecureStorageOnFreshInstall', () {
    test('wipes tokens left from a previous install', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final keychain = _Keychain()
        ..values['access_token'] = 'old'
        ..values['refresh_token'] = 'old';

      await clearSecureStorageOnFreshInstall(prefs, keychain);

      expect(keychain.values, isEmpty);
      expect(prefs.getBool(installMarkerKey), isTrue);
      expect(await SecureTokenStorage(keychain).readAccess(), isNull);
    });

    test('keeps the session on later launches', () async {
      SharedPreferences.setMockInitialValues({installMarkerKey: true});
      final prefs = await SharedPreferences.getInstance();
      final keychain = _Keychain()..values['access_token'] = 'a';

      await clearSecureStorageOnFreshInstall(prefs, keychain);

      expect(keychain.deleteAllCalls, 0);
      expect(keychain.values, {'access_token': 'a'});
    });

    test('runs only once across launches', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final keychain = _Keychain();

      await clearSecureStorageOnFreshInstall(prefs, keychain);
      keychain.values['access_token'] = 'new';
      await clearSecureStorageOnFreshInstall(prefs, keychain);

      expect(keychain.deleteAllCalls, 1);
      expect(keychain.values, {'access_token': 'new'});
    });

    test('retries on the next launch when the wipe fails', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final keychain = _Keychain()..failDeleteAll = true;

      await clearSecureStorageOnFreshInstall(prefs, keychain);
      expect(prefs.getBool(installMarkerKey), isNull);

      keychain.failDeleteAll = false;
      await clearSecureStorageOnFreshInstall(prefs, keychain);
      expect(keychain.deleteAllCalls, 2);
      expect(prefs.getBool(installMarkerKey), isTrue);
    });
  });
}
