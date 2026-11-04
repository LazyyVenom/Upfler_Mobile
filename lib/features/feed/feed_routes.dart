import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/feed/screens/feed_search_screen.dart';

GoRoute feedSearchRoute() => GoRoute(
  path: 'search',
  builder: (context, state) => const FeedSearchScreen(),
);
