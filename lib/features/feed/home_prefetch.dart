import 'package:upfler_mobile/core/api/endpoints.dart';
import 'package:upfler_mobile/core/api/prefetch.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';

List<PrefetchRequest> homePrefetchRequests() => [
  (
    path: Endpoints.socialFeed,
    query: {
      'filter': FeedFilter.all.wire,
      'page': 1,
      'size': socialFeedPageSize,
    },
  ),
  (path: Endpoints.habitsMe, query: const {}),
  (path: Endpoints.notificationsUnreadCount, query: const {}),
];
