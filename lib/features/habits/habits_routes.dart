import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habit_detail_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute habitDetailRoute() => nativeRoute(
  path: 'habits/:habit_id',
  builder: (context, state) => HabitDetailScreen(
    habitId: state.pathParameters['habit_id']!,
    username: state.uri.queryParameters['user'],
  ),
);
