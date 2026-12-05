import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/social/providers/suggested_people_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_analytics.dart';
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
  test('toggleFollow tracks follow and unfollow from suggestions', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') return (200, _page());
      return (204, null);
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
        analyticsProvider.overrideWithValue(analytics),
      ],
    );
    addTearDown(container.dispose);
    final notifier = container.read(suggestedPeopleProvider.notifier);
    await container.read(suggestedPeopleProvider.future);

    await notifier.toggleFollow('x');
    await notifier.toggleFollow('x');

    expect(analytics.events.map((e) => e.name), [
      AnalyticsEvents.userFollowed,
      AnalyticsEvents.userUnfollowed,
    ]);
    expect(
      analytics.events.map((e) => e.properties),
      everyElement({'source': 'suggested'}),
    );
  });
}
