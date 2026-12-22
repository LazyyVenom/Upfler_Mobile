import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import 'package:upfler_mobile/features/social/widgets/user_feed.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';

import '../../../support/test_app.dart';

const demoUsername = 'demo';

const demoUser = UserMe(
  email: 'demo@example.com',
  username: demoUsername,
  firstName: 'Demo',
  xpPoints: 0,
);

Map<String, dynamic> postJson({
  String id = 'post-1',
  String username = 'ada',
  String name = 'Ada Lovelace',
  String? title,
  String content = 'Hit my reading goal.',
  String publishingType = 'PUBLIC',
  List<Map<String, dynamic>> attachments = const [],
  Map<String, int>? reactions,
  Map<String, bool>? userReactions,
  bool isBookmarked = false,
}) {
  return {
    'id': id,
    'user_id': 'user-$username',
    'title': title,
    'content': content,
    'publishing_type': publishingType,
    'created_at': '2026-10-14T09:00:00Z',
    'updated_at': null,
    'attachments': attachments,
    'author': {
      'username': username,
      'name': name,
      'avatar_url': null,
      'level': 4,
      'tier_name': 'Scout',
    },
    'reactions':
        reactions ?? {'fire': 2, 'clap': 0, 'rocket': 0, 'inspired': 1},
    'user_reactions':
        userReactions ??
        {'fire': false, 'clap': false, 'rocket': false, 'inspired': false},
    'is_bookmarked': isBookmarked,
  };
}

Map<String, dynamic> pageJson(
  List<Object?> items, {
  int? total,
  int page = 1,
  int size = 20,
}) {
  final count = total ?? items.length;
  return {
    'items': items,
    'total': count,
    'page': page,
    'size': size,
    'pages': count == 0 ? 1 : ((count + size - 1) ~/ size),
  };
}

class FeedTestPage extends StatelessWidget {
  const FeedTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: CustomScrollView(slivers: [UserFeedSlivers()]));
  }
}

Future<void> pumpSocialApp(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required List<RouteBase> routes,
  String location = '/',
  bool signedIn = true,
  List<Override> extraOverrides = const [],
}) async {
  final overrides = [
    ...await testOverrides(adapter: adapter),
    ...extraOverrides,
    sessionProvider.overrideWith(
      () => FakeSession(
        signedIn
            ? const SessionState.signedIn(demoUser)
            : const SessionState.signedOut(),
      ),
    ),
  ];
  final router = GoRouter(
    initialLocation: location,
    routes: [
      ...routes,
      GoRoute(
        path: '/login',
        builder: (context, state) => const Scaffold(body: Text('LOGIN PAGE')),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const Scaffold(body: Text('SIGNUP PAGE')),
      ),
      GoRoute(
        path: '/p/:post_id',
        builder: (context, state) =>
            Scaffold(body: Text('POST ${state.pathParameters['post_id']}')),
      ),
      GoRoute(
        path: '/feed',
        builder: (context, state) => const Scaffold(body: Text('FEED PAGE')),
        routes: [
          GoRoute(
            path: 'posts/:post_id',
            builder: (context, state) =>
                Scaffold(body: Text('POST ${state.pathParameters['post_id']}')),
          ),
          GoRoute(
            path: 'users/:username',
            builder: (context, state) {
              final tab = state.uri.queryParameters['tab'];
              final username = state.pathParameters['username'];
              return Scaffold(
                body: Text(
                  tab == null
                      ? 'PROFILE $username'
                      : 'PROFILE $username tab=$tab',
                ),
              );
            },
          ),
          GoRoute(
            path: 'habits/:habit_id',
            builder: (context, state) =>
                Scaffold(body: Text('HABIT ${state.uri}')),
          ),
          GoRoute(
            path: 'learnings/:learning_id',
            builder: (context, state) => Scaffold(
              body: Text('LEARNING ${state.pathParameters['learning_id']}'),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/today',
        builder: (context, state) => Scaffold(
          body: Text(
            state.uri.queryParameters.isEmpty
                ? 'TODAY PAGE'
                : 'TODAY PAGE ${state.uri}',
          ),
        ),
      ),
      GoRoute(
        path: '/you',
        builder: (context, state) => Scaffold(
          body: Text(
            state.uri.queryParameters['tab'] == 'learnings'
                ? 'LEARNINGS PAGE'
                : 'YOU PAGE ${state.uri}',
          ),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
        builder: (context, child) => UiToastHost(child: child!),
      ),
    ),
  );
}

Map<String, dynamic> attachmentJson({
  required String type,
  Map<String, dynamic>? snapshot,
  String id = 'att-1',
  String? learningId,
}) {
  return {
    'id': id,
    'attachment_type': type,
    'habit_log_id': null,
    'learning_id': learningId,
    'goal_id': null,
    'task_id': null,
    'snapshot_data': snapshot,
    'created_at': '2026-10-12T08:30:00Z',
  };
}

void useTallSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
}
