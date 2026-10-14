import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/you/providers/interests_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _category(String id) => {
  'id': id,
  'name': 'Category $id',
  'icon_url': 'https://example.com/$id.png',
  'description': null,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 50,
  'pages': 1,
};

void main() {
  test('interests commit from the previous account does not change the new account baseline', () async {
    var mine = [_category('c1')];
    final postSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'POST') {
        if (!postSent.isCompleted) postSent.complete();
        await gate.future;
        return (200, null);
      }
      if (options.path == '/users/interests/me') {
        return (200, _page(mine));
      }
      return (200, _page([_category('c1'), _category('c2')]));
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
      ],
    );
    addTearDown(container.dispose);
    await container.read(interestsProvider.future);
    final notifier = container.read(interestsProvider.notifier);
    notifier.toggle('c2');

    final committing = notifier.commit();
    await postSent.future;
    mine = [];
    switchAccount(container, 'bob');
    await container.read(interestsProvider.future);
    gate.complete();
    await committing;

    expect(container.read(interestsProvider).requireValue.initial, isEmpty);
  });
}
