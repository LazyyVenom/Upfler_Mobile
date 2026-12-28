import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/habits_routes.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

import '../../../support/settle.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';

import '../../../support/test_app.dart';

const _templateId = '6b1c8f2e-4a5d-4f0e-9d2a-1f2e3d4c5b6a';
const _logId = 'log-1';

final _now = DateTime.utc(2026, 10, 14, 12);
const _year = 2026;
const _month = 10;
final _monthPadded = _month.toString().padLeft(2, '0');

const _templateJson = {
  'id': _templateId,
  'category_name': 'Health',
  'name': 'Drink water',
  'icon_url': null,
  'habit_type': 'POSITIVE',
  'unit_name': 'Glass',
  'unit_abbreviation': 'gl',
};

const _userHabitJson = {
  'template_id': _templateId,
  'name': 'Drink water',
  'value': 3,
  'streak': 4,
  'target_value': 8,
  'unit_name': 'Glass',
  'unit_abbreviation': 'gl',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
};

const _logJson = [
  {
    'id': _logId,
    'template_id': _templateId,
    'date': '2026-10-12',
    'value': 3,
    'status': 'INCOMPLETE',
    'log_note': 'Morning',
    'logged_at': null,
  },
];

Map<String, dynamic> _statsFor(Map<String, String> query) {
  final year = int.parse(query['year'] ?? '$_year');
  final month = query['month'] == null ? null : int.parse(query['month']!);
  final String start;
  final String end;
  if (month == null) {
    start = '$year-01-01';
    end = '$year-12-31';
  } else {
    final mm = month.toString().padLeft(2, '0');
    final last = DateTime.utc(year, month + 1, 0).day;
    start = '$year-$mm-01';
    end = '$year-$mm-${last.toString().padLeft(2, '0')}';
  }
  return {
    'habit_id': _templateId,
    'start_date': start,
    'end_date': end,
    'data': {'$year-$_monthPadded-02': 8, '$year-$_monthPadded-03': 3},
    'days': {
      '$year-$_monthPadded-02': {'value': 8, 'status': 'COMPLETE'},
      '$year-$_monthPadded-03': {'value': 3, 'status': 'INCOMPLETE'},
    },
    'total_count': 1,
    'streak': 1,
    'longest_streak': 3,
    'completion_rate': 0.5,
    'target_value': 8,
    'target_type': 'DAILY',
    'unit_abbreviation': 'gl',
  };
}

Map<String, String> _query(RequestOptions options) => {
  for (final entry in options.queryParameters.entries)
    if (entry.value != null) entry.key: '${entry.value}',
};

UserMe _alice() => const UserMe(
  email: 'alice@example.com',
  username: 'alice',
  firstName: 'Alice',
  xpPoints: 0,
);

Future<void> _pumpDetail(
  WidgetTester tester, {
  required FakeResponderAdapter adapter,
  required String location,
  bool signedIn = true,
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final overrides = await testOverrides(adapter: adapter);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/today',
        builder: (context, state) => const Scaffold(body: Text('TODAY PAGE')),
        routes: [habitDetailRoute()],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        clockProvider.overrideWithValue(() => _now),
        sessionProvider.overrideWith(
          () => FakeSession(
            signedIn
                ? SessionState.signedIn(_alice())
                : const SessionState.signedOut(),
          ),
        ),
      ],
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
      ),
    ),
  );
  await settleWidgets(tester);
}

FakeResponderAdapter _ownAdapter({
  bool adopted = true,
  int statsStatus = 200,
  List<Map<String, dynamic>>? logs,
  List<String>? deletedPaths,
}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    if (options.method == 'DELETE' && path.startsWith('/habits/logs/')) {
      deletedPaths?.add(path);
      return (204, null);
    }
    if (path == '/habits/templates/$_templateId') {
      return (200, _templateJson);
    }
    if (path == '/habits/me') {
      return (200, adopted ? [_userHabitJson] : <Map<String, dynamic>>[]);
    }
    if (path == '/habits/me/$_templateId/stats') {
      if (statsStatus != 200) {
        return (statsStatus, null);
      }
      return (200, _statsFor(_query(options)));
    }
    if (path == '/habits/logs') {
      return (200, logs ?? _logJson);
    }
    return (404, {'detail': 'not found: $path'});
  });
}

bool _isDeleteLogButton(Widget widget) =>
    widget is Semantics && widget.properties.label == 'Delete log';

void main() {
  testWidgets('renders own habit header, progress, logs and stats', (
    tester,
  ) async {
    final adapter = _ownAdapter();
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    expect(find.text('Drink water'), findsNWidgets(2));
    expect(find.textContaining('Today: ', findRichText: true), findsOneWidget);
    expect(find.text('Recent Logs'), findsOneWidget);
    expect(find.text('Morning'), findsOneWidget);
    expect(find.text('Longest Streak'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Trend (gl)'), findsOneWidget);

    final statsRequest = adapter.requests.firstWhere(
      (r) => r.path == '/habits/me/$_templateId/stats',
    );
    expect(statsRequest.queryParameters['year'], _year);
    expect(statsRequest.queryParameters.containsKey('month'), isFalse);
    final logsRequest = adapter.requests.firstWhere(
      (r) => r.path == '/habits/logs',
    );
    expect(logsRequest.queryParameters['template_id'], _templateId);
    expect(logsRequest.queryParameters['to_date'], '2026-10-14');
  });

  testWidgets('logging from the detail page refreshes it', (tester) async {
    var logged = false;
    Object? body;
    final adapter = FakeResponderAdapter((options) {
      final path = options.path;
      if (path == '/habits/templates/$_templateId') {
        return (200, _templateJson);
      }
      if (path == '/habits/me') {
        return (
          200,
          [
            {..._userHabitJson, 'value': logged ? 8 : 3},
          ],
        );
      }
      if (path == '/habits/me/$_templateId/stats') {
        return (200, _statsFor(_query(options)));
      }
      if (path == '/habits/logs' && options.method == 'POST') {
        logged = true;
        body = options.data;
        return (200, {..._logJson.first, 'value': 8, 'rewards': null});
      }
      if (path == '/habits/logs') {
        return (200, logged ? _logJson : <Map<String, dynamic>>[]);
      }
      return (404, null);
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );
    int statsRequests() => adapter.requests
        .where((r) => r.path == '/habits/me/$_templateId/stats')
        .length;
    final statsBefore = statsRequests();
    expect(find.text('Recent Logs'), findsNothing);

    await tester.tap(find.text('Log'));
    await settleWidgets(tester);
    await settleWidgets(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(EditableText).first, '8');
    await tester.tap(find.text('Log').last);
    await settleWidgets(tester);

    expect(body, containsPair('value', 8));
    expect(find.textContaining('8 / 8', findRichText: true), findsOneWidget);
    expect(find.text('Recent Logs'), findsOneWidget);
    expect(statsRequests(), greaterThan(statsBefore));
  });

  testWidgets('viewing another user habit uses the public processed endpoint', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      final path = options.path;
      if (path == '/habits/templates/$_templateId') {
        return (200, _templateJson);
      }
      if (path == '/habits/users/bob/$_templateId/stats/processed') {
        return (200, _statsFor(_query(options)));
      }
      if (path == '/habits/me') {
        return (200, <Map<String, dynamic>>[]);
      }
      return (404, {'detail': 'not found: $path'});
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId?user=bob',
    );

    expect(find.text('Longest Streak'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.textContaining('Today: ', findRichText: true), findsNothing);
    expect(find.text('Recent Logs'), findsNothing);
    expect(find.text('Add habit'), findsOneWidget);
    expect(
      adapter.requests.any((r) => r.path.startsWith('/habits/me/')),
      isFalse,
    );
    expect(adapter.requests.any((r) => r.path == '/habits/logs'), isFalse);
  });

  testWidgets('another user habit you already track links to yours', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      final path = options.path;
      if (path == '/habits/templates/$_templateId') {
        return (200, _templateJson);
      }
      if (path == '/habits/users/bob/$_templateId/stats/processed') {
        return (200, _statsFor(_query(options)));
      }
      if (path == '/habits/me') {
        return (200, [_userHabitJson]);
      }
      return (404, {'detail': 'not found: $path'});
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId?user=bob',
    );

    expect(find.text('You track this habit'), findsOneWidget);
    expect(find.text('Add habit'), findsNothing);
    await tester.tap(find.text('Open yours'));
    await settleWidgets(tester);
    expect(find.textContaining('Today: ', findRichText: true), findsOneWidget);
  });

  testWidgets('switching the period refetches stats for the chosen month', (
    tester,
  ) async {
    final adapter = _ownAdapter();
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );
    final yearRequests = adapter.requests
        .where((r) => r.path == '/habits/me/$_templateId/stats')
        .length;

    await tester.tap(find.text('Month'));
    await settleWidgets(tester);

    final monthRequests = adapter.requests.where(
      (r) =>
          r.path == '/habits/me/$_templateId/stats' &&
          r.queryParameters['month'] != null,
    );
    expect(monthRequests, isNotEmpty);
    expect(monthRequests.last.queryParameters['month'], _month);
    expect(
      adapter.requests
          .where((r) => r.path == '/habits/me/$_templateId/stats')
          .length,
      greaterThan(yearRequests),
    );
  });

  testWidgets('habit that is not adopted offers adopt and no stats', (
    tester,
  ) async {
    final adapter = _ownAdapter(adopted: false);
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    await tester.tap(find.text('Add habit'));
    await settleWidgets(tester);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Recent Logs'), findsNothing);
    expect(find.text('Longest Streak'), findsNothing);
    expect(adapter.requests.any((r) => r.path.endsWith('/stats')), isFalse);
  });

  testWidgets('stats without logged data hide the trend and logs cards', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      final path = options.path;
      if (path == '/habits/templates/$_templateId') {
        return (200, _templateJson);
      }
      if (path == '/habits/me') {
        return (200, [_userHabitJson]);
      }
      if (path == '/habits/me/$_templateId/stats') {
        final body = _statsFor(_query(options));
        return (
          200,
          {...body, 'data': <String, dynamic>{}, 'days': <String, dynamic>{}},
        );
      }
      if (path == '/habits/logs') {
        return (200, <Map<String, dynamic>>[]);
      }
      return (404, null);
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Trend (gl)'), findsNothing);
    expect(find.text('Recent Logs'), findsNothing);
    expect(find.text('Morning'), findsNothing);
  });

  testWidgets('stats failure shows an error message', (tester) async {
    final adapter = _ownAdapter(statsStatus: 500);
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(find.text('Longest Streak'), findsNothing);
  });

  testWidgets('unknown template shows the not found state', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      return (404, {'detail': 'Habit template not found'});
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    expect(find.text('This page wandered off'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('failure-inline-notFound')),
      findsOneWidget,
    );
  });

  testWidgets('deleting a log calls the endpoint and removes the row', (
    tester,
  ) async {
    final deleted = <String>[];
    final adapter = _ownAdapter(deletedPaths: deleted);
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
    );

    expect(find.text('Morning'), findsOneWidget);
    await tester.tap(find.byWidgetPredicate(_isDeleteLogButton).first);
    await settleWidgets(tester);

    expect(deleted, ['/habits/logs/$_logId']);
    expect(find.text('Morning'), findsNothing);
  });

  testWidgets('signed out viewer of own habit route sees no stats request', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/habits/templates/$_templateId') {
        return (200, _templateJson);
      }
      return (401, {'detail': 'Not authenticated'});
    });
    await _pumpDetail(
      tester,
      adapter: adapter,
      location: '/today/habits/$_templateId',
      signedIn: false,
    );

    expect(find.text('Drink water'), findsNWidgets(2));
    expect(find.text('Longest Streak'), findsNothing);
    expect(adapter.requests.any((r) => r.path.endsWith('/stats')), isFalse);
  });
}
