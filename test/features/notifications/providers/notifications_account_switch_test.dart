import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/notifications_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _notif(String id) => {
  'id': id,
  'type': 'FOLLOW',
  'category': 'SOCIAL',
  'entity_id': null,
  'payload': null,
  'read': false,
  'created_at': '2026-10-13T09:15:00Z',
  'actor': {'username': 'ravi', 'name': 'Ravi K', 'avatar_url': null},
};

Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 20,
  'pages': 1,
};

ProviderContainer _container(FakeResponderAdapter adapter) {
  final container = ProviderContainer(
    overrides: [
      dioProvider.overrideWithValue(buildFakeDio(adapter)),
      switchableUsername,
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('unread refresh started for the previous account cannot overwrite the new count', () async {
    var count = 3;
    var gated = false;
    final gate = Completer<void>();
    final sent = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == '/notifications/unread-count') {
        if (gated) {
          sent.complete();
          await gate.future;
          return (200, {'count': 7});
        }
        return (200, {'count': count});
      }
      return (200, _page([]));
    });
    final container = _container(adapter);
    await container.read(unreadCountProvider.future);

    gated = true;
    final refreshing = container.read(unreadCountProvider.notifier).refresh();
    await sent.future;
    gated = false;
    count = 1;
    switchAccount(container, 'bob');
    await container.read(unreadCountProvider.future);
    gate.complete();
    await refreshing;

    expect(container.read(unreadCountProvider).value, 1);
  });

  test('markRead failure after an account switch leaves the new account count alone', () async {
    var count = 3;
    var unreadFails = false;
    final patchSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.path == '/notifications/unread-count') {
        if (unreadFails) return (500, {'detail': 'nope'});
        return (200, {'count': count});
      }
      if (options.method == 'PATCH') {
        if (!patchSent.isCompleted) patchSent.complete();
        await gate.future;
        return (500, {'detail': 'nope'});
      }
      return (200, _page([_notif('a')]));
    });
    final container = _container(adapter);
    final notifier = container.read(notificationsProvider.notifier);
    await notifier.reload();
    await container.read(unreadCountProvider.future);

    final marking = notifier.markRead('a', read: true);
    await patchSent.future;
    count = 5;
    switchAccount(container, 'bob');
    await container.read(unreadCountProvider.future);
    unreadFails = true;
    gate.complete();
    await marking;

    expect(container.read(unreadCountProvider).value, 5);
    expect(container.read(notificationsProvider).items, isEmpty);
  });
}
