import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';
import 'package:upfler_mobile/features/profile/screens/follow_list_screen.dart';
import 'package:upfler_mobile/features/profile/screens/user_screen.dart';

final List<RouteBase> profileRoutes = [
  GoRoute(
    path: '/u/:username',
    builder: (context, state) {
      final username = state.pathParameters['username']!;
      return UserScreen(key: ValueKey(username), username: username);
    },
  ),
  GoRoute(
    path: '/u/:username/followers',
    builder: (context, state) => FollowListScreen(
      key: ValueKey('followers-${state.pathParameters['username']}'),
      username: state.pathParameters['username']!,
      mode: FollowListMode.followers,
    ),
  ),
  GoRoute(
    path: '/u/:username/following',
    builder: (context, state) => FollowListScreen(
      key: ValueKey('following-${state.pathParameters['username']}'),
      username: state.pathParameters['username']!,
      mode: FollowListMode.following,
    ),
  ),
];
