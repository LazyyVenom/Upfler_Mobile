import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';
import 'package:upfler_mobile/features/profile/providers/follow_list_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/profile_test_support.dart';

const _key = (username: 'ada', mode: FollowListMode.followers);

ProviderContainer _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) {
  return ProviderContainer.test(
    overrides: [
      currentUsernameProvider.overrideWithValue(demoUsername),
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      followRepositoryProvider.overrideWithValue(
        FollowRepository(buildFakeDio(adapter)),
      ),
    ],
  );
}

void main() {
  test('loads the first page and appends the next on loadMore', () async {
    final adapter = FakeResponderAdapter((options) {
      final page = options.queryParameters['page'] as int;
      final items = page == 1
          ? [followItemJson(username: 'grace')]
          : [followItemJson(username: 'linus')];
      return (200, pageJson(items, total: 2, page: page, size: 1));
    });
    final container = _container(adapter);
    container.listen(followListProvider(_key), (_, _) {});

    final first = await container.read(followListProvider(_key).future);
    expect(first.items.map((i) => i.username), ['grace']);
    expect(first.hasMore, isTrue);
    expect(adapter.last.uri.path, '/users/ada/followers');

    await container.read(followListProvider(_key).notifier).loadMore();

    final state = container.read(followListProvider(_key)).value!;
    expect(state.items.map((i) => i.username), ['grace', 'linus']);
    expect(state.hasMore, isFalse);
    expect(state.loadingMore, isFalse);
  });

  test('toggleFollow sends the matching request and flips the row', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PUT' || options.method == 'DELETE') {
        return (204, null);
      }
      return (
        200,
        pageJson([
          followItemJson(username: 'grace', youFollow: true),
          followItemJson(username: 'linus'),
        ]),
      );
    });
    final analytics = FakeAnalytics();
    final container = _container(adapter, analytics: analytics);
    container.listen(followListProvider(_key), (_, _) {});
    final notifier = container.read(followListProvider(_key).notifier);
    await container.read(followListProvider(_key).future);

    await notifier.toggleFollow('grace');
    await notifier.toggleFollow('linus');

    final items = container.read(followListProvider(_key)).value!.items;
    expect(items[0].youFollow, isFalse);
    expect(items[1].youFollow, isTrue);
    expect(adapter.requests.map((r) => r.method), ['GET', 'DELETE', 'PUT']);
    expect(analytics.events.map((e) => e.name), [
      AnalyticsEvents.userUnfollowed,
      AnalyticsEvents.userFollowed,
    ]);
    expect(
      analytics.events.map((e) => e.properties),
      everyElement({'source': 'follow_list'}),
    );
  });

  test('a failed toggle rolls the row back and rethrows', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PUT') return (500, {'detail': 'nope'});
      return (200, pageJson([followItemJson(username: 'linus')]));
    });
    final container = _container(adapter);
    container.listen(followListProvider(_key), (_, _) {});
    final notifier = container.read(followListProvider(_key).notifier);
    await container.read(followListProvider(_key).future);

    await expectLater(
      notifier.toggleFollow('linus'),
      throwsA(isA<DioException>()),
    );

    final items = container.read(followListProvider(_key)).value!.items;
    expect(items.single.youFollow, isFalse);
  });
}
