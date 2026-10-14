import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/home/screens/home_screen.dart';

final List<RouteBase> homeShellRoutes = [
  GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
];
