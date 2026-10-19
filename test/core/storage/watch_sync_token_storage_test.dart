import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/config/env.dart';
import 'package:upfler_mobile/core/storage/watch_sync_token_storage.dart';

import '../../support/fake_watch_bridge.dart';
import '../../support/in_memory_token_storage.dart';

void main() {
  test('save forwards tokens to watch', () async {
    final inner = InMemoryTokenStorage();
    final bridge = RecordingWatchBridge();
    final storage = WatchSyncTokenStorage(inner, bridge);

    await storage.save('a', 'r');

    expect(await inner.readAccess(), 'a');
    expect(await inner.readRefresh(), 'r');
    expect(bridge.sessions.single, (
      access: 'a',
      refresh: 'r',
      baseUrl: Env.apiBaseUrl,
    ));
  });

  test('clear clears watch', () async {
    final inner = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final bridge = RecordingWatchBridge();
    final storage = WatchSyncTokenStorage(inner, bridge);

    await storage.clear();

    expect(await inner.readAccess(), isNull);
    expect(await inner.readRefresh(), isNull);
    expect(bridge.clears, 1);
  });

  test('bridge failure does not break save', () async {
    final inner = InMemoryTokenStorage();
    final bridge = RecordingWatchBridge()..error = StateError('watch down');
    final storage = WatchSyncTokenStorage(inner, bridge);

    await storage.save('a', 'r');

    expect(await inner.readAccess(), 'a');
    expect(await inner.readRefresh(), 'r');
  });

  test('bridge failure does not break clear', () async {
    final inner = InMemoryTokenStorage(access: 'a', refresh: 'r');
    final bridge = RecordingWatchBridge()..error = StateError('watch down');
    final storage = WatchSyncTokenStorage(inner, bridge);

    await storage.clear();

    expect(await inner.readAccess(), isNull);
  });
}
