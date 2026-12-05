import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/suggested_user.dart';
import 'package:upfler_mobile/features/social/models/feed_filter.dart';
import 'package:upfler_mobile/features/social/providers/social_feed_provider.dart';

const suggestedPeopleLimit = 5;

class SuggestedPeople {
  const SuggestedPeople({required this.users, this.following = const {}});

  final List<SuggestedUser> users;
  final Set<String> following;

  bool isFollowing(String username) => following.contains(username);
}

class SuggestedPeopleNotifier extends AsyncNotifier<SuggestedPeople> {
  @override
  Future<SuggestedPeople> build() async {
    final me = ref.watch(currentUsernameProvider)?.toLowerCase();
    final page = await ref
        .read(profileRepositoryProvider)
        .fetchSuggestedUsers(size: suggestedPeopleLimit);
    final users = page.items
        .where((user) => user.username.toLowerCase() != me)
        .take(suggestedPeopleLimit)
        .toList();
    return SuggestedPeople(users: users);
  }

  bool _stillSignedInAs(String? viewer) =>
      ref.mounted && ref.read(currentUsernameProvider) == viewer;

  Future<void> toggleFollow(String username) async {
    final current = state.value;
    if (current == null) return;
    final viewer = ref.read(currentUsernameProvider);
    final wasFollowing = current.isFollowing(username);
    state = AsyncData(_withFollowing(current, username, !wasFollowing));
    final follows = ref.read(followRepositoryProvider);
    try {
      if (wasFollowing) {
        await follows.unfollow(username);
        ref.track(AnalyticsEvents.userUnfollowed, {
          AnalyticsProps.source: FollowSources.suggested,
        });
      } else {
        await follows.follow(username);
        ref.track(AnalyticsEvents.userFollowed, {
          AnalyticsProps.source: FollowSources.suggested,
        });
      }
    } catch (_) {
      final latest = state.value;
      if (_stillSignedInAs(viewer) && latest != null) {
        state = AsyncData(_withFollowing(latest, username, wasFollowing));
      }
      rethrow;
    }
    if (!_stillSignedInAs(viewer)) return;
    final feed = ref.read(socialFeedProvider.notifier);
    if (ref.read(socialFeedProvider).filter == FeedFilter.following) {
      unawaited(feed.fetchFeed());
    }
  }

  SuggestedPeople _withFollowing(
    SuggestedPeople source,
    String username,
    bool follow,
  ) {
    final following = {...source.following};
    if (follow) {
      following.add(username);
    } else {
      following.remove(username);
    }
    return SuggestedPeople(users: source.users, following: following);
  }
}

final suggestedPeopleProvider =
    AsyncNotifierProvider<SuggestedPeopleNotifier, SuggestedPeople>(
      SuggestedPeopleNotifier.new,
    );
