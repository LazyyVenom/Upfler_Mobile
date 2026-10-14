import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/screens/post_screen.dart';
import 'package:upfler_mobile/features/social/screens/saved_screen.dart';

final List<RouteBase> socialShellRoutes = [
  GoRoute(path: '/saved', builder: (context, state) => const SavedScreen()),
];

final List<RouteBase> socialRoutes = [
  GoRoute(
    path: '/p/:post_id',
    builder: (context, state) =>
        PostScreen(postId: state.pathParameters['post_id']!),
  ),
];
