import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/providers/public_profile_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/profile_test_support.dart';

ProviderContainer _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) {
  final dio = buildFakeDio(adapter);
  return ProviderContainer.test(
    overrides: [
      currentUsernameProvider.overrideWithValue(demoUsername),
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      profileRepositoryProvider.overrideWithValue(ProfileRepository(dio)),
      followRepositoryProvider.overrideWithValue(FollowRepository(dio)),
    ],
  );
}

void main() {
  test('loads the profile with progress, goals and xp', () async {
    final adapter = FakeResponderAdapter.json(
      publicProfileJson(
        userProgress: {
          'PUBLIC': [habitProgressJson()],
        },
        goals: {
          'PUBLIC': [
            {'id': 'g1', 'title': 'Ship the engine'},
          ],
        },
      ),
    );
    final container = _container(adapter);

    final profile = await container.read(publicProfileProvider('ada').future);

    expect(profile.username, 'ada');
    expect(profile.xpStatus?.level, 4);
    expect(profile.userProgress['PUBLIC']!.single.templateId, 'tpl-1');
    expect(profile.goals['PUBLIC']!.single.title, 'Ship the engine');
    expect(adapter.last.uri.path, '/users/profile/ada');
  });

  test('follow updates state before the request completes', () async {
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'PUT') {
        await gate.future;
        return (204, null);
      }
      return (200, publicProfileJson());
    });
    final container = _container(adapter);
    container.listen(publicProfileProvider('ada'), (_, _) {});
    await container.read(publicProfileProvider('ada').future);

    final notifier = container.read(publicProfileProvider('ada').notifier);
    final pending = notifier.follow();
    final optimistic = container.read(publicProfileProvider('ada')).value!;
    expect(optimistic.youFollow, isTrue);
    expect(optimistic.followers, 13);

    gate.complete();
    await pending;
    expect(adapter.countFor('/users/me/following/ada'), 1);
    expect(
      container.read(publicProfileProvider('ada')).value!.youFollow,
      isTrue,
    );
  });

  test('a failed follow rolls back and rethrows', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PUT') {
        return (500, {'detail': 'boom'});
      }
      return (200, publicProfileJson());
    });
    final container = _container(adapter);
    container.listen(publicProfileProvider('ada'), (_, _) {});
    await container.read(publicProfileProvider('ada').future);

    await expectLater(
      container.read(publicProfileProvider('ada').notifier).follow(),
      throwsA(isA<DioException>()),
    );

    final restored = container.read(publicProfileProvider('ada')).value!;
    expect(restored.youFollow, isFalse);
    expect(restored.followers, 12);
  });

  test('a failed unfollow restores the follow state', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') {
        return (500, {'detail': 'boom'});
      }
      return (200, publicProfileJson(youFollow: true, followers: 1));
    });
    final container = _container(adapter);
    container.listen(publicProfileProvider('ada'), (_, _) {});
    await container.read(publicProfileProvider('ada').future);

    await expectLater(
      container.read(publicProfileProvider('ada').notifier).unfollow(),
      throwsA(isA<DioException>()),
    );

    final restored = container.read(publicProfileProvider('ada')).value!;
    expect(restored.youFollow, isTrue);
    expect(restored.followers, 1);
  });

  test('unfollow never drops the follower count below zero', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (204, null);
      return (200, publicProfileJson(youFollow: true, followers: 0));
    });
    final container = _container(adapter);
    container.listen(publicProfileProvider('ada'), (_, _) {});
    await container.read(publicProfileProvider('ada').future);

    await container.read(publicProfileProvider('ada').notifier).unfollow();

    final profile = container.read(publicProfileProvider('ada')).value!;
    expect(profile.youFollow, isFalse);
    expect(profile.followers, 0);
    expect(adapter.countFor('/users/me/following/ada'), 1);
  });

  test(
    'follow and unfollow track their events with the profile source',
    () async {
      final analytics = FakeAnalytics();
      final adapter = FakeResponderAdapter((options) {
        if (options.method == 'PUT' || options.method == 'DELETE') {
          return (204, null);
        }
        return (200, publicProfileJson());
      });
      final container = _container(adapter, analytics: analytics);
      container.listen(publicProfileProvider('ada'), (_, _) {});
      await container.read(publicProfileProvider('ada').future);
      final notifier = container.read(publicProfileProvider('ada').notifier);

      await notifier.follow();
      await notifier.unfollow();

      expect(analytics.events.map((e) => e.name), [
        AnalyticsEvents.userFollowed,
        AnalyticsEvents.userUnfollowed,
      ]);
      expect(analytics.events.last.properties, {'source': 'profile'});
    },
  );

  test('a failed unfollow tracks nothing', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (500, {'detail': 'boom'});
      return (200, publicProfileJson(youFollow: true, followers: 1));
    });
    final container = _container(adapter, analytics: analytics);
    container.listen(publicProfileProvider('ada'), (_, _) {});
    await container.read(publicProfileProvider('ada').future);

    await expectLater(
      container.read(publicProfileProvider('ada').notifier).unfollow(),
      throwsA(isA<DioException>()),
    );

    expect(analytics.events, isEmpty);
  });
}
