import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habit_detail_screen.dart';

final List<RouteBase> habitsShellRoutes = [];

final List<RouteBase> habitsRoutes = [
  GoRoute(
    path: '/h/:habit_id',
    builder: (context, state) => HabitDetailScreen(
      habitId: state.pathParameters['habit_id']!,
      username: state.uri.queryParameters['user'],
    ),
  ),
];
