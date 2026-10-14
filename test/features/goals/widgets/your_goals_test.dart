import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/goals/widgets/your_goals.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

Map<String, dynamic> _goalJson(String id, String title) => {
  'id': id,
  'title': title,
  'description': 'Train three times a week',
  'quote': null,
  'publishing_type': 'FRIENDS',
  'created_at': '2026-10-01T08:30:00Z',
};

Map<String, dynamic> _listBody(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const UiToastHost(
          child: Scaffold(body: SingleChildScrollView(child: YourGoals())),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  testWidgets('shows goals and the empty state', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, _listBody([_goalJson('g1', 'Run a marathon')])),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text('Goals You Mentioned'), findsOneWidget);
    expect(find.text('Run a marathon'), findsOneWidget);

    await tester.tap(find.text('Run a marathon'));
    await tester.pumpAndSettle();
    expect(find.text('Train three times a week'), findsOneWidget);
  });

  testWidgets('shows the empty state when there are no goals', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, _listBody([])));
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text('No long-term goals set'), findsOneWidget);
  });

  testWidgets('add sheet posts a goal with null optional fields', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, _goalJson('new', 'Read more'));
      }
      return (200, _listBody([]));
    });
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add goal'));
    await tester.pumpAndSettle();
    expect(find.text('Add Goal'), findsNWidgets(2));

    await tester.enterText(find.byType(TextField).first, 'Read more');
    await tester.pump();
    await tester.tap(find.text('Add Goal').last);
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.path, '/goals');
    expect(post.data, {
      'title': 'Read more',
      'description': null,
      'quote': null,
      'publishing_type': 'PRIVATE',
    });
  });

  testWidgets('edit sheet can delete a goal', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') {
        return (204, null);
      }
      return (200, _listBody([_goalJson('g1', 'Run a marathon')]));
    });
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Edit goal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    final delete = adapter.requests.firstWhere((r) => r.method == 'DELETE');
    expect(delete.path, '/goals/g1');
    expect(find.text('Run a marathon'), findsNothing);
  });
}
