import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/notifications/screens/notifications_screen.dart';

GoRoute notificationsRoute() => GoRoute(
  path: 'notifications',
  builder: (context, state) => const NotificationsScreen(),
);
