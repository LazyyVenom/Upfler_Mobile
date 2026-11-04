import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habit_detail_screen.dart';

GoRoute habitDetailRoute() => GoRoute(
  path: 'habits/:habit_id',
  builder: (context, state) => HabitDetailScreen(
    habitId: state.pathParameters['habit_id']!,
    username: state.uri.queryParameters['user'],
  ),
);
