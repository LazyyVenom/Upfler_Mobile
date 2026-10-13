import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/progress/screens/progress_screen.dart';

final List<RouteBase> progressShellRoutes = [
  GoRoute(
    path: '/progress',
    builder: (context, state) => const ProgressScreen(),
  ),
];
