import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/moderation/screens/blocked_users_screen.dart';
import 'package:upfler_mobile/features/pets/pets_routes.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/you/screens/appearance_screen.dart';
import 'package:upfler_mobile/features/you/screens/notification_settings_screen.dart';
import 'package:upfler_mobile/features/you/screens/profile_details_screen.dart';
import 'package:upfler_mobile/features/you/screens/settings_screen.dart';
import 'package:upfler_mobile/features/you/screens/timezone_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute settingsRoute() => nativeRoute(
  path: 'settings',
  builder: (context, state) => const SettingsScreen(),
  routes: [
    petsRoute(),
    savedRoute(),
    nativeRoute(
      path: 'profile',
      builder: (context, state) => const ProfileDetailsScreen(),
    ),
    nativeRoute(
      path: 'timezone',
      builder: (context, state) => const TimezoneScreen(),
    ),
    nativeRoute(
      path: 'appearance',
      builder: (context, state) => const AppearanceScreen(),
    ),
    nativeRoute(
      path: 'notifications',
      builder: (context, state) => const NotificationSettingsScreen(),
    ),
    nativeRoute(
      path: 'blocked',
      builder: (context, state) => const BlockedUsersScreen(),
    ),
  ],
);
