import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/screens/post_screen.dart';
import 'package:upfler_mobile/features/social/screens/saved_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute savedRoute() => nativeRoute(
  path: 'saved',
  builder: (context, state) => const SavedScreen(),
);

GoRoute postDetailRoute() => nativeRoute(
  path: 'posts/:post_id',
  builder: (context, state) =>
      PostScreen(postId: state.pathParameters['post_id']!),
);

final List<RouteBase> socialRoutes = [
  nativeRoute(
    path: '/p/:post_id',
    builder: (context, state) =>
        PostScreen(postId: state.pathParameters['post_id']!),
  ),
];
