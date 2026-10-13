import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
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
    'created_at': DateTime.now()
        .toUtc()
        .subtract(const Duration(hours: 3))
        .toIso8601String(),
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

class FakeSession extends SessionController {
  FakeSession(this._initial);

  final SessionState _initial;

  @override
  SessionState build() => _initial;
}

Future<void> pumpSocialApp(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required List<RouteBase> routes,
  String location = '/',
  bool signedIn = true,
}) async {
  final overrides = [
    ...await testOverrides(adapter: adapter),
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
        path: '/u/:username',
        builder: (context, state) =>
            Scaffold(body: Text('PROFILE ${state.pathParameters['username']}')),
      ),
      GoRoute(
        path: '/h/:habit_id',
        builder: (context, state) => const Scaffold(body: Text('HABIT PAGE')),
      ),
      GoRoute(
        path: '/learnings',
        builder: (context, state) =>
            const Scaffold(body: Text('LEARNINGS PAGE')),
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
}) {
  return {
    'id': id,
    'attachment_type': type,
    'habit_log_id': null,
    'learning_id': null,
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
