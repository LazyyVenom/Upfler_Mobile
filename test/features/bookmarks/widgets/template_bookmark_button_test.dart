import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/bookmarks/widgets/template_bookmark_button.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../social/support/social_test_support.dart';

void main() {
  testWidgets('toggles a habit template bookmark through the API', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'GET') {
        return (
          200,
          pageJson([
            {
              'id': 'bm-t1',
              'target_type': 'HABIT_TEMPLATE',
              'target_id': 't1',
              'created_at': '2026-10-12T08:30:00Z',
              'title': 'Stretch',
              'content': null,
              'author': null,
              'category_name': 'Fitness',
            },
          ]),
        );
      }
      return (200, null);
    });
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(
            body: Center(child: TemplateBookmarkButton(templateId: 't1')),
          ),
        ),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Saved'), findsOneWidget);
    await tester.tap(find.byTooltip('Saved'));
    await tester.pumpAndSettle();

    final delete = adapter.requests.firstWhere((r) => r.method == 'DELETE');
    expect(delete.path, '/bookmarks/HABIT_TEMPLATE/t1');
    expect(find.byTooltip('Save template'), findsOneWidget);
  });
}
