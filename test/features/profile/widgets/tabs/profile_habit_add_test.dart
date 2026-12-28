import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/habits_tab.dart';

import '../../../../support/fake_responder_adapter.dart';
import '../../../../support/settle.dart';
import '../../support/profile_test_support.dart';

const _profile = PublicProfile(
  name: 'Ada',
  username: 'ada',
  userProgress: {
    'PUBLIC': [
      UserHabit(
        templateId: 'tpl-1',
        name: 'Read',
        value: 1,
        streak: 2,
        targetValue: 5,
        targetType: TargetType.weekly,
      ),
    ],
  },
);

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
  await pumpProfileApp(
    tester,
    adapter: adapter,
    location: '/feed/ada',
    routes: [
      GoRoute(
        path: 'ada',
        builder: (context, state) => const Scaffold(
          body: SingleChildScrollView(
            child: HabitsTab(mine: false, profile: _profile),
          ),
        ),
      ),
    ],
  );
  await settleWidgets(tester);
}

void main() {
  testWidgets('adds the habit with the same target', (tester) async {
    Object? body;
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/habits' && options.method == 'POST') {
        body = options.data;
        return (201, null);
      }
      if (options.path == '/habits/me') {
        return (200, body == null ? <Object>[] : [habitProgressJson()]);
      }
      return (404, null);
    });
    await _pump(tester, adapter);
    expect(find.text('Added'), findsNothing);

    await tester.tap(find.text('Add'));
    await settleWidgets(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Add').last);
    await settleWidgets(tester);

    expect(body, containsPair('template_id', 'tpl-1'));
    expect(body, containsPair('target_value', 5.0));
    expect(body, containsPair('target_type', 'WEEKLY'));
    await tester.pump(const Duration(seconds: 1));
    await settleWidgets(tester);
    expect(find.text('Added'), findsOneWidget);
    expect(find.text('Add'), findsNothing);
  });

  testWidgets('a habit you already track shows as added', (tester) async {
    await _pump(
      tester,
      FakeResponderAdapter(
        (options) => options.path == '/habits/me'
            ? (200, [habitProgressJson()])
            : (404, null),
      ),
    );
    expect(find.text('Added'), findsOneWidget);
    expect(find.text('Add'), findsNothing);
  });
}
