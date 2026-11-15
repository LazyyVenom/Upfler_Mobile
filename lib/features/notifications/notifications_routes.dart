import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/notifications/screens/notifications_screen.dart';
import 'package:upfler_mobile/features/you/screens/notification_settings_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute notificationsRoute() => nativeRoute(
  path: 'notifications',
  builder: (context, state) => const NotificationsScreen(),
  routes: [
    nativeRoute(
      path: 'settings',
      builder: (context, state) => const NotificationSettingsScreen(),
    ),
  ],
);
