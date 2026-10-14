import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/not_found_screen.dart';
import 'package:upfler_mobile/app/splash_screen.dart';
import 'package:upfler_mobile/dev/ui_kit_screen.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/habits/habits_routes.dart';
import 'package:upfler_mobile/features/home/home_routes.dart';
import 'package:upfler_mobile/features/learnings/learnings_routes.dart';
import 'package:upfler_mobile/features/notifications/notifications_routes.dart';
import 'package:upfler_mobile/features/pets/pets_routes.dart';
import 'package:upfler_mobile/features/profile/profile_routes.dart';
import 'package:upfler_mobile/features/progress/progress_routes.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/tasks/tasks_routes.dart';
import 'package:upfler_mobile/features/timer/timer_routes.dart';
import 'package:upfler_mobile/features/treasure/treasure_routes.dart';
import 'package:upfler_mobile/features/you/you_routes.dart';
import 'package:upfler_mobile/features/notifications/providers/unread_count_provider.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';

const _publicOnlyPaths = {'/login', '/signup'};
const _splashPath = '/splash';
const _uiKitPath = '/dev/ui-kit';

bool _isPublicPath(String path) => path.startsWith('/p/');

String? sessionRedirect(SessionStatus status, Uri uri) {
  final path = uri.path;
  final from = uri.queryParameters['from'];
  if (path == '/') {
    return '/home';
  }
  switch (status) {
    case SessionStatus.restoring:
      if (path == _splashPath) {
        return null;
      }
      return Uri(
        path: _splashPath,
        queryParameters: {'from': uri.toString()},
      ).toString();
    case SessionStatus.signedOut:
      if (_publicOnlyPaths.contains(path) || _isPublicPath(path)) {
        return null;
      }
      final target = path == _splashPath ? from : uri.toString();
      if (target == null || target == '/home') {
        return '/login';
      }
      return Uri(path: '/login', queryParameters: {'from': target}).toString();
    case SessionStatus.signedIn:
      if (_publicOnlyPaths.contains(path) || path == _splashPath) {
        return from ?? '/home';
      }
      return null;
  }
}

List<RouteBase> devRoutes({bool enabled = kDebugMode}) => [
  if (enabled)
    GoRoute(path: _uiKitPath, builder: (context, state) => const UiKitScreen()),
];

List<RouteBase> get _shellRoutes => [
  ...homeShellRoutes,
  ...habitsShellRoutes,
  ...tasksShellRoutes,
  ...timerShellRoutes,
  ...progressShellRoutes,
  ...learningsShellRoutes,
  ...petsShellRoutes,
  ...treasureShellRoutes,
  ...notificationsShellRoutes,
  ...socialShellRoutes,
  ...youShellRoutes,
];

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(
    sessionProvider.select((s) => s.status),
    (_, _) => refresh.value++,
  );
  final router = GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) =>
        sessionRedirect(ref.read(sessionProvider).status, state.uri),
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      GoRoute(
        path: _splashPath,
        builder: (context, state) => const SplashScreen(),
      ),
      ...authRoutes,
      ...devRoutes(),
      if (_shellRoutes.isNotEmpty)
        ShellRoute(
          builder: (context, state, child) =>
              ShellScaffold(location: state.uri.path, child: child),
          routes: _shellRoutes,
        ),
      ...habitsRoutes,
      ...socialRoutes,
      ...profileRoutes,
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});

class ShellScaffold extends ConsumerStatefulWidget {
  const ShellScaffold({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  ConsumerState<ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends ConsumerState<ShellScaffold> {
  @override
  void didUpdateWidget(ShellScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.location != widget.location) {
      ref.read(unreadCountProvider.notifier).refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    return AppShell(
      location: widget.location,
      onNavigate: (path) => context.go(path),
      unreadCount: unread,
      child: widget.child,
    );
  }
}
