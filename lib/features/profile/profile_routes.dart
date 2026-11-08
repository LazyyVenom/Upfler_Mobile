import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/profile/models/follow_list_mode.dart';
import 'package:upfler_mobile/features/profile/screens/follow_list_screen.dart';
import 'package:upfler_mobile/features/profile/screens/profile_view.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute userProfileRoute() => nativeRoute(
  path: 'users/:username',
  builder: (context, state) {
    final username = state.pathParameters['username']!;
    return UserProfileScreen(
      key: ValueKey(username),
      username: username,
      tab: profileTabFrom(state.uri.queryParameters['tab']),
    );
  },
  routes: [
    for (final mode in FollowListMode.values)
      nativeRoute(
        path: mode.name,
        builder: (context, state) => FollowListScreen(
          key: ValueKey('${mode.name}-${state.pathParameters['username']}'),
          username: state.pathParameters['username']!,
          mode: mode,
        ),
      ),
  ],
);
