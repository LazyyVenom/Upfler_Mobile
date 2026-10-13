import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habit_detail_screen.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';

final List<RouteBase> habitsShellRoutes = [
  GoRoute(
    path: '/habits',
    builder: (context, state) => const HabitsScreen(),
    routes: [
      GoRoute(
        path: 'create',
        builder: (context, state) => const HabitsScreen(openCreate: true),
      ),
    ],
  ),
];

final List<RouteBase> habitsRoutes = [
  GoRoute(
    path: '/h/:habit_id',
    builder: (context, state) => HabitDetailScreen(
      habitId: state.pathParameters['habit_id']!,
      username: state.uri.queryParameters['user'],
    ),
  ),
];
