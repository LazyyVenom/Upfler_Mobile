import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/app/not_found_screen.dart';
import 'package:upfler_mobile/app/splash_screen.dart';
import 'package:upfler_mobile/app/stale_refresh.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/screen_name.dart';
import 'package:upfler_mobile/dev/ui_kit_screen.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/auth/auth_routes.dart';
import 'package:upfler_mobile/features/habits/habits_routes.dart';
import 'package:upfler_mobile/features/learnings/learnings_routes.dart';
import 'package:upfler_mobile/features/near/near_routes.dart';
import 'package:upfler_mobile/features/feed/feed_routes.dart';
import 'package:upfler_mobile/features/feed/screens/feed_screen.dart';
import 'package:upfler_mobile/features/notifications/notifications_routes.dart';
import 'package:upfler_mobile/features/profile/profile_routes.dart';
import 'package:upfler_mobile/features/profile/screens/profile_view.dart';
import 'package:upfler_mobile/features/social/social_routes.dart';
import 'package:upfler_mobile/features/timer/screens/timer_screen.dart';
import 'package:upfler_mobile/features/timer/timer_routes.dart';
import 'package:upfler_mobile/features/habits/screens/habit_templates_screen.dart';
import 'package:upfler_mobile/features/tasks/screens/task_jar_screen.dart';
import 'package:upfler_mobile/features/today/screens/today_screen.dart';
import 'package:upfler_mobile/features/you/you_routes.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';

const _publicOnlyPaths = {'/login', '/signup'};
const _splashPath = '/splash';
const _uiKitPath = '/dev/ui-kit';

const _publicDetailPaths = {'p': 'posts', 'l': 'learnings'};

bool _isPublicPath(String path) =>
    _publicDetailPaths.keys.any((prefix) => path.startsWith('/$prefix/'));

String _withQuery(String path, Map<String, String> query) =>
    Uri(path: path, queryParameters: query.isEmpty ? null : query).toString();

String? legacyRedirect(Uri uri) {
  final path = uri.path;
  final query = uri.queryParameters;
  switch (path) {
    case '/':
    case '/home':
      return feedPath;
    case '/habits':
      return todayTabPath('habits');
    case '/habits/create':
      return _withQuery(todayPath, {'tab': 'habits', 'create': '1'});
    case '/tasks':
      return todayTabPath('tasks');
    case '/timer':
      return focusPath;
    case '/progress':
    case '$youPath/progress':
      return _withQuery(youPath, {'tab': 'progress'});
    case '/learnings':
    case '$youPath/learnings':
      return _withQuery(youPath, {'tab': 'learnings'});
    case '/pets':
      return '$youPath/settings/pets';
    case '/near':
      return _withQuery('$todayPath/near', query);
    case '/notifications':
      return '$feedPath/notifications';
    case '/saved':
      return '$feedPath/saved';
  }
  final segments = uri.pathSegments;
  if (segments.length >= 2) {
    final rest = segments.skip(1).join('/');
    switch (segments.first) {
      case 'u':
      case 'users':
        return _withQuery('$feedPath/users/$rest', query);
      case 'posts':
        return _withQuery('$feedPath/posts/$rest', query);
      case 'h':
        return _withQuery('$todayPath/habits/$rest', query);
    }
  }
  return null;
}

String? sessionRedirect(SessionStatus status, Uri uri) {
  final path = uri.path;
  final from = uri.queryParameters['from'];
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
      if (target != null && _isPublicPath(Uri.parse(target).path)) {
        return target;
      }
      if (target == null || target == feedPath || target == '/') {
        return '/login';
      }
      return Uri(path: '/login', queryParameters: {'from': target}).toString();
    case SessionStatus.signedIn:
      if (_publicOnlyPaths.contains(path) || path == _splashPath) {
        return from ?? feedPath;
      }
      final segments = uri.pathSegments;
      final detail = segments.length == 2
          ? _publicDetailPaths[segments.first]
          : null;
      if (detail != null) {
        return '$feedPath/$detail/${segments[1]}';
      }
      return null;
  }
}

String? appRedirect(SessionStatus status, Uri uri) =>
    legacyRedirect(uri) ?? sessionRedirect(status, uri);

List<RouteBase> devRoutes({bool enabled = kDebugMode}) => [
  if (enabled)
    nativeRoute(
      path: _uiKitPath,
      builder: (context, state) => const UiKitScreen(),
    ),
];

List<RouteBase> _detailRoutes() => [
  postDetailRoute(),
  userProfileRoute(),
  habitDetailRoute(),
  nearRoute(),
  learningDetailRoute(),
];

typedef ObserverFactory = NavigatorObserver? Function();

List<NavigatorObserver> _observersFrom(ObserverFactory? factory) => [
  ?factory?.call(),
];

StatefulShellRoute tabShellRoute({
  StatefulShellRouteBuilder? builder,
  ObserverFactory? observer,
}) => StatefulShellRoute.indexedStack(
  builder:
      builder ??
      (context, state, navigationShell) =>
          TabShellHost(location: state.uri, navigationShell: navigationShell),
  branches: [
    StatefulShellBranch(
      observers: _observersFrom(observer),
      routes: [
        nativeRoute(
          path: feedPath,
          builder: (context, state) => const FeedScreen(),
          routes: [
            notificationsRoute(),
            savedRoute(),
            feedSearchRoute(),
            ..._detailRoutes(),
          ],
        ),
      ],
    ),
    StatefulShellBranch(
      observers: _observersFrom(observer),
      routes: [
        nativeRoute(
          path: todayPath,
          builder: (context, state) => TodayScreen(
            key: ValueKey(state.uri.queryParameters['create']),
            segment: todaySegmentFrom(state.uri.queryParameters['tab']),
            openCreate: state.uri.queryParameters['create'] == '1',
          ),
          routes: [
            nativeRoute(
              path: 'templates',
              builder: (context, state) => const HabitTemplatesScreen(),
            ),
            nativeRoute(
              path: 'jar',
              builder: (context, state) => const TaskJarScreen(),
            ),
            ..._detailRoutes(),
          ],
        ),
      ],
    ),
    StatefulShellBranch(
      observers: _observersFrom(observer),
      routes: [
        nativeRoute(
          path: focusPath,
          builder: (context, state) => const TimerScreen(),
          routes: _detailRoutes(),
        ),
      ],
    ),
    StatefulShellBranch(
      observers: _observersFrom(observer),
      routes: [
        nativeRoute(
          path: youPath,
          builder: (context, state) => YouProfileScreen(
            tab: profileTabFrom(state.uri.queryParameters['tab']),
            openStudio: state.uri.queryParameters['studio'] == '1',
          ),
          routes: [settingsRoute(), ..._detailRoutes()],
        ),
      ],
    ),
  ],
);

List<RouteBase> appRoutes({ObserverFactory? observer}) => [
  nativeRoute(
    path: _splashPath,
    builder: (context, state) => const SplashScreen(),
  ),
  ...authRoutes,
  ...devRoutes(),
  tabShellRoute(observer: observer),
  ...socialRoutes,
  ...learningsRoutes,
  ...focusRoutes,
];

final routerProvider = Provider<GoRouter>((ref) {
  final analytics = ref.read(analyticsProvider);
  final refresh = ValueNotifier<int>(0);
  ref.listen(
    sessionProvider.select((s) => s.status),
    (_, _) => refresh.value++,
  );
  final router = GoRouter(
    initialLocation: feedPath,
    refreshListenable: refresh,
    redirect: (context, state) =>
        appRedirect(ref.read(sessionProvider).status, state.uri),
    errorBuilder: (context, state) => NotFoundScreen(error: state.error),
    observers: _observersFrom(analytics.navigatorObserver),
    routes: appRoutes(observer: analytics.navigatorObserver),
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});

class TabShellHost extends ConsumerStatefulWidget {
  const TabShellHost({
    super.key,
    required this.location,
    required this.navigationShell,
  });

  final Uri location;
  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<TabShellHost> createState() => _TabShellHostState();
}

class _TabShellHostState extends ConsumerState<TabShellHost> {
  final _visited = <int>{};
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _visited.add(widget.navigationShell.currentIndex);
    _lifecycle = AppLifecycleListener(
      onResume: () => refreshStaleUserData(ref),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(TabShellHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    final index = widget.navigationShell.currentIndex;
    final tabChanged = oldWidget.navigationShell.currentIndex != index;
    if (oldWidget.location != widget.location || tabChanged) {
      final stale = {
        StaleData.unread,
        if (tabChanged) ...?staleDataByTab[index],
      };
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) refreshStaleUserData(ref, stale);
      });
    }
    if (!tabChanged) return;
    if (_visited.add(index)) return;
    final name = screenNameFor(widget.location.path);
    if (name != null) ref.read(analyticsProvider).screen(name);
  }

  @override
  Widget build(BuildContext context) {
    return UiTabShell(
      navigationShell: widget.navigationShell,
      banner: const UiOfflineBanner(),
    );
  }
}
