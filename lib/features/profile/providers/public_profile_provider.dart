import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/follow_repository.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';

class PublicProfileController extends AsyncNotifier<PublicProfile> {
  PublicProfileController(this.username);

  final String username;

  @override
  Future<PublicProfile> build() {
    ref.watch(currentUsernameProvider);
    return ref.read(profileRepositoryProvider).fetchPublicProfile(username);
  }

  Future<void> follow() => _setFollowing(true);

  Future<void> unfollow() => _setFollowing(false);

  bool _stillSignedInAs(String? viewer) =>
      ref.mounted && ref.read(currentUsernameProvider) == viewer;

  Future<void> _setFollowing(bool follow) async {
    final current = state.value;
    if (current == null || current.youFollow == follow) return;
    final viewer = ref.read(currentUsernameProvider);
    final followers = follow
        ? current.followers + 1
        : math.max(0, current.followers - 1);
    state = AsyncData(
      current.copyWith(youFollow: follow, followers: followers),
    );
    final repository = ref.read(followRepositoryProvider);
    try {
      if (follow) {
        await repository.follow(username);
        ref.track(AnalyticsEvents.userFollowed, {
          AnalyticsProps.source: FollowSources.profile,
        });
      } else {
        await repository.unfollow(username);
        ref.track(AnalyticsEvents.userUnfollowed, {
          AnalyticsProps.source: FollowSources.profile,
        });
      }
    } catch (_) {
      final latest = state.value;
      if (_stillSignedInAs(viewer) && latest != null) {
        state = AsyncData(
          latest.copyWith(
            youFollow: current.youFollow,
            followers: current.followers,
          ),
        );
      }
      rethrow;
    }
  }
}

final publicProfileProvider = AsyncNotifierProvider.autoDispose
    .family<PublicProfileController, PublicProfile, String>(
      PublicProfileController.new,
      retry: (_, _) => null,
    );
