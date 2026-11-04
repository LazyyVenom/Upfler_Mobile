import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_item.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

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

void main() {
  testWidgets('tapping the habit name opens the habit detail route', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final overrides = await testOverrides(
      adapter: FakeResponderAdapter((_) => (404, {'detail': 'none'})),
    );
    final router = GoRouter(
      initialLocation: '/today',
      routes: [
        GoRoute(
          path: '/today',
          builder: (context, state) => Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: HabitItem(habit: _water),
            ),
          ),
        ),
        GoRoute(
          path: '/today/habits/:habit_id',
          builder: (context, state) => Scaffold(
            body: Text('Detail ${state.pathParameters['habit_id']}'),
          ),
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

    await tester.tap(find.text('Water'));
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/today/habits/t-water');
    expect(find.text('Detail t-water'), findsOneWidget);
  });
}
