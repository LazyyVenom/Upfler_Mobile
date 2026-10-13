import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/tasks/screens/tasks_screen.dart';

final List<RouteBase> tasksShellRoutes = [
  GoRoute(path: '/tasks', builder: (context, state) => const TasksScreen()),
];
