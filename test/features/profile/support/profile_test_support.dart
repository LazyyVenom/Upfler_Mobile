import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../../social/support/social_test_support.dart';

export '../../social/support/social_test_support.dart'
    show demoUser, demoUsername, pageJson, postJson;

Map<String, dynamic> publicProfileJson({
  String username = 'ada',
  String name = 'Ada Lovelace',
  String? bio = 'Analytical engine enthusiast.',
  bool mine = false,
  bool youFollow = false,
  bool followsYou = false,
  int followers = 12,
  int following = 3,
  String? countryCode = 'GB',
  List<Map<String, dynamic>> socialProfiles = const [],
  List<Map<String, dynamic>> interests = const [],
  Map<String, Object?> userProgress = const {},
  Map<String, Object?> goals = const {},
  List<Map<String, dynamic>> habitTemplates = const [],
  Map<String, dynamic>? xpStatus,
  Map<String, Object?> progressTrackers = const {},
  Map<String, Object?> learnings = const {},
}) {
  return {
    'name': name,
    'username': username,
    'bio': bio,
    'mine': mine,
    'avatar_url': null,
    'followers': followers,
    'following': following,
    'follows_you': followsYou,
    'you_follow': youFollow,
    'country_code': countryCode,
    'xp_status':
        xpStatus ??
        {
          'xp': 420,
          'level': 4,
          'required_xp': 500,
          'level_name': 'Scout',
          'tier': 'Bronze',
          'current_level_xp': 300,
          'next_level_xp': 600,
          'xp_into_level': 120,
          'xp_for_next_level': 300,
          'is_max_level': false,
        },
    'habit_templates': habitTemplates,
    'interests': interests,
    'social_profiles': socialProfiles,
    'user_progress': userProgress,
    'goals': goals,
    'tasks': <String, Object?>{},
    'progress_trackers': progressTrackers,
    'learnings': learnings,
  };
}

Map<String, dynamic> habitProgressJson({
  String templateId = 'tpl-1',
  String name = 'Read',
  double value = 2,
  double targetValue = 4,
  int streak = 3,
  String? publishingType = 'PUBLIC',
}) {
  return {
    'template_id': templateId,
    'name': name,
    'value': value,
    'streak': streak,
    'target_value': targetValue,
    'unit_name': 'pages',
    'unit_abbreviation': 'pg',
    'min_value': 0,
    'target_type': 'DAILY',
    'publishing_type': publishingType,
  };
}

Map<String, dynamic> followItemJson({
  required String username,
  String name = 'Grace Hopper',
  bool youFollow = false,
  bool followsYou = false,
}) {
  return {
    'username': username,
    'name': name,
    'avatar_url': null,
    'you_follow': youFollow,
    'follows_you': followsYou,
  };
}

GoRoute _learningStub() => GoRoute(
  path: 'learnings/:learning_id',
  builder: (context, state) => Scaffold(body: Text('LEARNING ${state.uri}')),
);

Future<void> pumpProfileApp(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required String location,
  required List<RouteBase> routes,
  String username = demoUsername,
  Widget Function(GoRouterState state)? youBuilder,
  Brightness brightness = Brightness.light,
}) async {
  final overrides = [
    ...await testOverrides(adapter: adapter),
    sessionProvider.overrideWith(
      () => FakeSession(
        SessionState.signedIn(demoUser.copyWith(username: username)),
      ),
    ),
  ];
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/feed',
        builder: (context, state) => const Scaffold(body: Text('HOME PAGE')),
        routes: [
          ...routes,
          GoRoute(
            path: 'habits/:habit_id',
            builder: (context, state) =>
                Scaffold(body: Text('HABIT ${state.uri}')),
          ),
          _learningStub(),
        ],
      ),
      GoRoute(
        path: '/you',
        builder: (context, state) =>
            youBuilder?.call(state) ?? const Scaffold(body: Text('YOU PAGE')),
        routes: [
          ...routes,
          _learningStub(),
          GoRoute(
            path: 'settings',
            builder: (context, state) =>
                const Scaffold(body: Text('SETTINGS PAGE')),
          ),
          GoRoute(
            path: 'settings/treasures',
            builder: (context, state) =>
                const Scaffold(body: Text('TREASURES PAGE')),
          ),
          GoRoute(
            path: 'settings/profile',
            builder: (context, state) =>
                const Scaffold(body: Text('PROFILE DETAILS PAGE')),
          ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: themeFor(brightness, AccentId.indigo),
        routerConfig: router,
        builder: (context, child) => UiToastHost(child: child!),
      ),
    ),
  );
}
