import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/screens/focus_fullscreen_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

const focusModePath = '/focus-mode';

String focusModeLocation(FocusKind kind) => '$focusModePath/${kind.name}';

final List<RouteBase> focusRoutes = [
  nativeRoute(
    path: focusModeLocation(FocusKind.timer),
    builder: (context, state) => const TimerFullscreenScreen(),
  ),
  nativeRoute(
    path: focusModeLocation(FocusKind.stopwatch),
    builder: (context, state) => const StopwatchFullscreenScreen(),
  ),
];
