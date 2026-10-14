import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';

final List<RouteBase> timerShellRoutes = [
  GoRoute(path: '/timer', builder: (context, state) => const TimerScreen()),
];
