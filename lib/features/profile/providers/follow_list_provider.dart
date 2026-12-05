import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/page.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_item.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';

const followListPageSize = 20;

typedef FollowListKey = ({String username, FollowListMode mode});

@immutable
class FollowListState {
  const FollowListState({
    required this.items,
    required this.page,
    required this.pages,
    this.loadingMore = false,
  });

  final List<FollowListItem> items;
  final int page;
  final int pages;
  final bool loadingMore;

  bool get hasMore => page < pages;

  FollowListState copyWith({
    List<FollowListItem>? items,
    int? page,
    int? pages,
    bool? loadingMore,
  }) {
    return FollowListState(
      items: items ?? this.items,
      page: page ?? this.page,
      pages: pages ?? this.pages,
      loadingMore: loadingMore ?? this.loadingMore,
    );
  }
}

class FollowListController extends AsyncNotifier<FollowListState> {
  FollowListController(this.key);

  final FollowListKey key;

  FollowRepository get _repository => ref.read(followRepositoryProvider);

  @override
  Future<FollowListState> build() async {
    ref.watch(currentUsernameProvider);
    final page = await _fetch(1);
    return FollowListState(
      items: page.items,
      page: page.page,
      pages: page.pages,
    );
  }

  bool _stillSignedInAs(String? viewer) =>
      ref.mounted && ref.read(currentUsernameProvider) == viewer;

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.loadingMore || !current.hasMore) return;
    final viewer = ref.read(currentUsernameProvider);
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final page = await _fetch(current.page + 1);
      if (!_stillSignedInAs(viewer)) return;
      final latest = state.value ?? current;
      state = AsyncData(
        latest.copyWith(
          items: [...latest.items, ...page.items],
          page: page.page,
          pages: page.pages,
          loadingMore: false,
        ),
      );
    } catch (_) {
      if (_stillSignedInAs(viewer)) {
        final latest = state.value ?? current;
        state = AsyncData(latest.copyWith(loadingMore: false));
      }
      rethrow;
    }
  }

  Future<void> toggleFollow(String username) async {
    final current = state.value;
    final target = current?.items.where((item) => item.username == username);
    if (current == null || target == null || target.isEmpty) return;
    final viewer = ref.read(currentUsernameProvider);
    final wasFollowing = target.first.youFollow;
    _setFollowing(username, !wasFollowing);
    try {
      if (wasFollowing) {
        await _repository.unfollow(username);
        ref.track(AnalyticsEvents.userUnfollowed, {
          AnalyticsProps.source: FollowSources.followList,
        });
      } else {
        await _repository.follow(username);
        ref.track(AnalyticsEvents.userFollowed, {
          AnalyticsProps.source: FollowSources.followList,
        });
      }
    } catch (_) {
      if (_stillSignedInAs(viewer)) {
        _setFollowing(username, wasFollowing);
      }
      rethrow;
    }
  }

  void _setFollowing(String username, bool value) {
    final latest = state.value;
    if (latest == null) return;
    state = AsyncData(
      latest.copyWith(
        items: [
          for (final item in latest.items)
            item.username == username ? item.copyWith(youFollow: value) : item,
        ],
      ),
    );
  }

  Future<Page<FollowListItem>> _fetch(int page) {
    return switch (key.mode) {
      FollowListMode.followers => _repository.fetchFollowers(
        key.username,
        page: page,
        size: followListPageSize,
      ),
      FollowListMode.following => _repository.fetchFollowing(
        key.username,
        page: page,
        size: followListPageSize,
      ),
    };
  }
}

final followListProvider = AsyncNotifierProvider.autoDispose
    .family<FollowListController, FollowListState, FollowListKey>(
      FollowListController.new,
      retry: (_, _) => null,
    );
