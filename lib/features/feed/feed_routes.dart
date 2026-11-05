import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/feed/screens/feed_search_screen.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';

GoRoute feedSearchRoute() => nativeRoute(
  path: 'search',
  builder: (context, state) => const FeedSearchScreen(),
);
