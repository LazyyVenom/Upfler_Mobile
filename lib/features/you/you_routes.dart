import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/you/screens/you_screen.dart';

final List<RouteBase> youShellRoutes = [
  GoRoute(path: '/you', builder: (context, state) => const YouScreen()),
];
