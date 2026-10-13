import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/notifications/screens/notifications_screen.dart';

final List<RouteBase> notificationsShellRoutes = [
  GoRoute(
    path: '/notifications',
    builder: (context, state) => const NotificationsScreen(),
  ),
];
