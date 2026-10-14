import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/social/data/social_repository.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

ProviderContainer _container(FakeResponderAdapter adapter) {
  final dio = buildFakeDio(adapter);
  final container = ProviderContainer(
    overrides: [
      socialRepositoryProvider.overrideWithValue(SocialRepository(dio)),
      bookmarksRepositoryProvider.overrideWithValue(BookmarksRepository(dio)),
      switchableUsername,
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('addPost ignores a post created for the previous account', () async {
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'GET') return (200, pageJson([]));
      await gate.future;
      return (200, postJson(id: 'mine'));
    });
    final container = _container(adapter);
    final notifier = container.read(socialFeedProvider.notifier);
    await notifier.fetchFeed();

    final adding = notifier.addPost(
      const CreatePostRequest(
        content: 'Hi',
        publishingType: PublishingType.public,
      ),
    );
    switchAccount(container, 'bob');
    gate.complete();
    await adding;

    expect(container.read(socialFeedProvider).posts, isEmpty);
    expect(container.read(socialFeedProvider).total, 0);
  });

  test(
    'deletePost does not restore a post into another account feed on failure',
    () async {
      final gate = Completer<void>();
      final adapter = FakeResponderAdapter((options) async {
        if (options.method == 'GET') {
          return (200, pageJson([postJson(id: 'a')]));
        }
        await gate.future;
        return (500, {'detail': 'nope'});
      });
      final container = _container(adapter);
      final notifier = container.read(socialFeedProvider.notifier);
      await notifier.fetchFeed();

      final deleting = expectLater(
        notifier.deletePost('a'),
        throwsA(isA<DioException>()),
      );
      switchAccount(container, 'bob');
      gate.complete();
      await deleting;

      expect(container.read(socialFeedProvider).posts, isEmpty);
    },
  );
}
