import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/pets/pets_routes.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/treasure/treasure_routes.dart';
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
    treasuresRoute(),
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
  ],
);
