import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/features/habits/widgets/story_progress_ring.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

final _water = UserHabit.fromJson({
  'template_id': 't-water',
  'name': 'Water',
  'value': 2,
  'streak': 3,
  'target_value': 8,
  'unit_name': 'Glasses',
  'unit_abbreviation': 'gl',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
});

Future<GoRouter> _pump(
  WidgetTester tester, {
  UserHabit? habit,
  FakeResponderAdapter? adapter,
}) async {
  tester.view.physicalSize = const Size(800, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final overrides = await testOverrides(
    adapter: adapter ?? FakeResponderAdapter((_) => (404, {'detail': 'none'})),
  );
  final router = GoRouter(
    initialLocation: '/today',
    routes: [
      GoRoute(
        path: '/today',
        builder: (context, state) => Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: HabitItem(habit: habit ?? _water),
          ),
        ),
      ),
      GoRoute(
        path: '/today/habits/:habit_id',
        builder: (context, state) =>
            Scaffold(body: Text('Detail ${state.pathParameters['habit_id']}')),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
        profileTimeZoneProvider.overrideWithValue('UTC'),
      ],
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('tapping the habit name opens the habit detail route', (
    tester,
  ) async {
    final router = await _pump(tester);

    await tester.tap(find.text('Water'));
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/today/habits/t-water');
    expect(find.text('Detail t-water'), findsOneWidget);
  });

  testWidgets('a finished habit shows a single check mark', (tester) async {
    await _pump(tester, habit: _water.copyWith(value: 8));

    final checks = find.byWidgetPredicate(
      (w) =>
          w is FaIcon && w.icon?.codePoint == FontAwesomeIcons.check.codePoint,
    );
    expect(checks, findsOneWidget);
    expect(
      find.descendant(of: find.byType(StoryProgressRing), matching: checks),
      findsOneWidget,
    );
    expect(find.widgetWithText(UiButton, 'Log'), findsOneWidget);
  });

  testWidgets('deleting asks once and keeps the logs warning', (tester) async {
    final adapter = FakeResponderAdapter(
      (options) => options.method == 'DELETE' ? (204, null) : (200, <Object>[]),
    );
    await _pump(tester, adapter: adapter);

    await tester.tap(find.bySemanticsLabel('Habit options'));
    await tester.pumpAndSettle();
    expect(find.text('Share'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Remove Water?'), findsOneWidget);
    expect(
      find.text(
        'Its logs and streak will be deleted. You can add it again later.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(
      adapter.requests.where((r) => r.method == 'DELETE').single.path,
      '/habits/t-water',
    );
  });
}
