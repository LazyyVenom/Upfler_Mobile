import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

Map<String, dynamic> _page() => {
  'items': [
    {
      'username': 'x',
      'name': 'X',
      'avatar_url': null,
      'bio': null,
      'xp_points': 0,
    },
  ],
  'total': 1,
  'page': 1,
  'size': 5,
  'pages': 1,
};

void main() {
  test('toggleFollow rollback does not change the following state of another account', () async {
    final gate = Completer<void>();
    final unfollowSent = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'GET') return (200, _page());
      if (options.method == 'PUT') return (204, null);
      unfollowSent.complete();
      await gate.future;
      return (500, {'detail': 'nope'});
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
      ],
    );
    addTearDown(container.dispose);
    final notifier = container.read(suggestedPeopleProvider.notifier);
    await container.read(suggestedPeopleProvider.future);
    await notifier.toggleFollow('x');

    final unfollow = expectLater(
      notifier.toggleFollow('x'),
      throwsA(isA<DioException>()),
    );
    await unfollowSent.future;
    switchAccount(container, 'bob');
    await container.read(suggestedPeopleProvider.future);
    gate.complete();
    await unfollow;

    expect(
      container.read(suggestedPeopleProvider).requireValue.isFollowing('x'),
      isFalse,
    );
  });
}
