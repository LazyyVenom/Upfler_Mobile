import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/learnings/screens/learning_detail_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute learningDetailRoute() => nativeRoute(
  path: 'learnings/:learning_id',
  builder: (context, state) =>
      LearningDetailScreen(learningId: state.pathParameters['learning_id']!),
);

final List<RouteBase> learningsRoutes = [
  nativeRoute(
    path: '/l/:learning_id',
    builder: (context, state) =>
        LearningDetailScreen(learningId: state.pathParameters['learning_id']!),
  ),
];
