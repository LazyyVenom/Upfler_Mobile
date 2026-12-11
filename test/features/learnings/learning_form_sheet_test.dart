import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import '../../support/fake_responder_adapter.dart';
import '../social/support/social_test_support.dart';

final _learning = {
  'id': 'l1',
  'user_id': 'u1',
  'title': 'Old',
  'takeaway': null,
  'category': null,
  'publishing_type': 'PRIVATE',
  'created_at': '2026-12-01T09:00:00Z',
  'updated_at': '2026-12-01T09:00:00Z',
};

FakeResponderAdapter _adapter() {
  return FakeResponderAdapter((options) {
    if (options.path == '/learnings/me/categories') {
      return (
        200,
        {
          'items': ['Mindset', 'Health'],
        },
      );
    }
    if (options.path == '/learnings' && options.method == 'GET') {
      return (200, {'items': <Object>[], 'total': 0});
    }
    return (200, _learning);
  });
}

Future<void> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  Learning? editItem,
}) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    location: '/form',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: Text('HOME')),
        routes: [
          GoRoute(
            path: 'form',
            builder: (context, state) => Scaffold(
              body: SingleChildScrollView(
                child: LearningForm(editItem: editItem),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

UiButton _save(WidgetTester tester) =>
    tester.widget<UiButton>(find.widgetWithText(UiButton, 'Save Learning'));

void main() {
  testWidgets('saves a learning with only a title', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(_save(tester).onPressed, isNull);
    expect(find.text('(optional)'), findsNWidgets(2));
    expect(find.text('Mindset'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '  Ship small ');
    await tester.pump();
    expect(_save(tester).onPressed, isNotNull);

    await tester.tap(find.text('Save Learning'));
    await tester.pumpAndSettle();

    final post = adapter.requests.singleWhere((r) => r.method == 'POST');
    expect(post.json, {
      'title': 'Ship small',
      'takeaway': null,
      'category': null,
      'publishing_type': 'PRIVATE',
    });
    expect(find.text('HOME'), findsOneWidget);
  });

  testWidgets('picks a previous category from the suggestions', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Walk');
    await tester.tap(find.text('Health'));
    await tester.pump();
    await tester.tap(find.text('Save Learning'));
    await tester.pumpAndSettle();

    final post = adapter.requests.singleWhere((r) => r.method == 'POST');
    expect((post.json! as Map)['category'], 'Health');
  });

  testWidgets('editing clears an emptied takeaway and category', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(
      tester,
      adapter,
      editItem: Learning(
        id: 'l1',
        userId: 'u1',
        title: 'Old',
        takeaway: 'Body',
        category: 'Mindset',
        createdAt: DateTime.utc(2026, 12),
        updatedAt: DateTime.utc(2026, 12),
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(1), '');
    await tester.enterText(fields.at(2), ' ');
    await tester.pump();
    await tester.tap(find.text('Save Learning'));
    await tester.pumpAndSettle();

    final patch = adapter.requests.singleWhere((r) => r.method == 'PATCH');
    expect(patch.json, {
      'title': 'Old',
      'takeaway': null,
      'category': null,
      'publishing_type': 'PRIVATE',
    });
  });
}
