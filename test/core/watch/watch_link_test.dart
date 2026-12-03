import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/watch/watch_link.dart';
import 'package:upfler_mobile/features/auth/data/auth_repository.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/fake_watch_bridge.dart';
import '../../support/in_memory_watch_token_store.dart';

Future<void> _drain() => Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  test(
    'unlink during an in-flight link never pushes the new session',
    () async {
      final bridge = RecordingWatchBridge()..available = true;
      final store = InMemoryWatchTokenStore();
      final started = Completer<void>();
      final release = Completer<void>();
      final adapter = FakeResponderAdapter((options) async {
        if (options.path == '/auth/device-token') {
          started.complete();
          await release.future;
          return (200, {'access_token': 'wa', 'refresh_token': 'wr'});
        }
        return (204, null);
      });
      final link = WatchLink(
        bridge: bridge,
        store: store,
        auth: () => AuthRepository(buildFakeDio(adapter)),
      );

      final linking = link.link();
      await started.future;
      await link.unlink();
      expect(bridge.clears, 1);
      release.complete();
      await linking;
      await _drain();

      expect(bridge.sessions, isEmpty);
      expect(bridge.clears, 1);
      expect(store.value, isNull);
      expect(
        adapter.requests.singleWhere((r) => r.path == '/auth/logout').data,
        {'refresh_token': 'wr'},
      );
    },
  );

  test('unlink before a link starts skips minting entirely', () async {
    final bridge = RecordingWatchBridge()..available = true;
    final adapter = FakeResponderAdapter((_) => (204, null));
    final link = WatchLink(
      bridge: bridge,
      store: InMemoryWatchTokenStore(),
      auth: () => AuthRepository(buildFakeDio(adapter)),
    );

    await Future.wait([link.link(), link.unlink()]);

    expect(adapter.countFor('/auth/device-token'), 0);
    expect(bridge.sessions, isEmpty);
  });

  test('a failed device token request leaves the watch untouched', () async {
    final bridge = RecordingWatchBridge()..available = true;
    final store = InMemoryWatchTokenStore('existing');
    final adapter = FakeResponderAdapter((_) => (500, {'detail': 'x'}));
    final link = WatchLink(
      bridge: bridge,
      store: store,
      auth: () => AuthRepository(buildFakeDio(adapter)),
    );

    await link.link();

    expect(bridge.sessions, isEmpty);
    expect(store.value, 'existing');
  });
}
