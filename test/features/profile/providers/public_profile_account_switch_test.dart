import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

void main() {
  test('follow rollback from the previous viewer does not change the new viewer profile', () async {
    var youFollow = true;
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
          'name': 'Ada',
          'username': 'ada',
          'followers': 4,
          'following': 2,
          'you_follow': youFollow,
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
    final subscription = container.listen(
      publicProfileProvider('ada'),
      (_, _) {},
    );
    addTearDown(subscription.close);
    await container.read(publicProfileProvider('ada').future);

    final unfollowing = expectLater(
      container.read(publicProfileProvider('ada').notifier).unfollow(),
      throwsA(anything),
    );
    await deleteSent.future;
    youFollow = false;
    switchAccount(container, 'bob');
    await container.read(publicProfileProvider('ada').future);
    gate.complete();
    await unfollowing;

    expect(
      container.read(publicProfileProvider('ada')).requireValue.youFollow,
      isFalse,
    );
  });
}
