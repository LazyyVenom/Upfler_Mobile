import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/learnings/screens/learnings_screen.dart';

final List<RouteBase> learningsShellRoutes = [
  GoRoute(
    path: '/learnings',
    builder: (context, state) => const LearningsScreen(),
  ),
];
