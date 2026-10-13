import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/add_post.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

const _prompt = 'Share your progress, learnings, or milestone...';

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const Scaffold(body: SingleChildScrollView(child: AddPost())),
      ),
    ],
  );
}

void main() {
  testWidgets('tapping the prompt opens the create post sheet', (tester) async {
    await _pump(tester, FakeResponderAdapter((_) => (200, null)));
    await tester.pumpAndSettle();

    await tester.tap(find.text(_prompt));
    await tester.pumpAndSettle();

    expect(find.text('Create Community Post'), findsOneWidget);
    expect(find.text('Publish Post'), findsOneWidget);
  });

  testWidgets('publishing sends the content and closes the sheet', (
    tester,
  ) async {
    useTallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (200, postJson(id: 'new', content: 'Today I learned'));
      }
      return (200, pageJson(<Object>[]));
    });
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text(_prompt));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), 'Today I learned');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publish Post'));
    await tester.pumpAndSettle();

    final request = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(request.path, '/social/posts');
    final body = request.data as Map<String, dynamic>;
    expect(body['content'], 'Today I learned');
    expect(body['publishing_type'], 'PUBLIC');
    expect(body['attachments'], isEmpty);
    expect(find.text('Create Community Post'), findsNothing);
  });

  testWidgets('a failed publish keeps the sheet open with the message', (
    tester,
  ) async {
    useTallSurface(tester);
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (500, {'detail': 'Publishing is closed'});
      }
      return (200, pageJson(<Object>[]));
    });
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text(_prompt));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), 'Hello');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Publish Post'));
    await tester.pumpAndSettle();

    expect(find.text('Publishing is closed'), findsOneWidget);
    expect(find.text('Create Community Post'), findsOneWidget);
  });
}
