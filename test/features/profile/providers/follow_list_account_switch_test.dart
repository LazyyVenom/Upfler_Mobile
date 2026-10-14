import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';
import 'package:upfler_mobile/features/profile/providers/follow_list_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

void main() {
  test('unfollow rollback from the previous viewer does not change the new viewer list', () async {
    var carlFollowed = true;
    final deleteSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'DELETE') {
        if (!deleteSent.isCompleted) deleteSent.complete();
        await gate.future;
        return (500, {'detail': 'nope'});
      }
      return (
        200,
        {
          'items': [
            {'username': 'carl', 'name': 'Carl', 'you_follow': carlFollowed},
          ],
          'total': 1,
          'page': 1,
          'size': 20,
          'pages': 1,
        },
      );
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
      ],
    );
    addTearDown(container.dispose);
    const key = (username: 'ada', mode: FollowListMode.followers);
    final subscription = container.listen(followListProvider(key), (_, _) {});
    addTearDown(subscription.close);
    await container.read(followListProvider(key).future);

    final unfollowing = expectLater(
      container.read(followListProvider(key).notifier).toggleFollow('carl'),
      throwsA(isA<DioException>()),
    );
    await deleteSent.future;
    carlFollowed = false;
    switchAccount(container, 'bob');
    await container.read(followListProvider(key).future);
    gate.complete();
    await unfollowing;

    expect(
      container
          .read(followListProvider(key))
          .requireValue
          .items
          .single
          .youFollow,
      isFalse,
    );
  });
}
