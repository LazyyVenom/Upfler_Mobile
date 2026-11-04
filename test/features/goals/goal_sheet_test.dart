import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import '../auth/auth_fonts.dart';

final _goal = Goal(
  id: 'g1',
  title: 'Run a marathon',
  publishingType: PublishingType.private,
  createdAt: DateTime.utc(2026, 10, 1),
);

Future<FakeResponderAdapter> _pump(WidgetTester tester) async {
  final adapter = FakeResponderAdapter((options) {
    if (options.method == 'DELETE') return (204, null);
    return (200, {'items': [], 'total': 0, 'page': 1, 'size': 100, 'pages': 1});
  });
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: Scaffold(
          body: SingleChildScrollView(child: GoalForm(goal: _goal)),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return adapter;
}

void main() {
  useAuthFonts();

  testWidgets('Delete asks for confirmation and cancelling keeps the goal', (
    tester,
  ) async {
    final adapter = await _pump(tester);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete "Run a marathon"?'), findsOneWidget);
    expect(adapter.requests.where((r) => r.method == 'DELETE'), isEmpty);

    await tester.tap(find.text('Cancel').last);
    await tester.pumpAndSettle();
    expect(adapter.requests.where((r) => r.method == 'DELETE'), isEmpty);
  });

  testWidgets('confirming deletes the goal', (tester) async {
    final adapter = await _pump(tester);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();

    final deletes = adapter.requests.where((r) => r.method == 'DELETE');
    expect(deletes.map((r) => r.path), ['/goals/g1']);
  });
}
