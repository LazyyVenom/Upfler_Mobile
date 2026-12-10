import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text_field.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

Map<String, dynamic> _user(String username, String firstName) => {
  'username': username,
  'first_name': firstName,
  'last_name': null,
  'avatar_url': null,
};

FakeResponderAdapter _adapter() {
  return FakeResponderAdapter((options) {
    if (options.path == '/users') {
      return (
        200,
        pageJson([
          _user('ada', 'Ada'),
          _user(demoUsername, 'Demo'),
          _user('alan', 'Alan'),
        ]),
      );
    }
    return (200, null);
  });
}

Future<TextEditingController> _pumpField(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  int? maxLength,
}) async {
  final controller = TextEditingController();
  addTearDown(controller.dispose);
  await pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: MentionTextField(
              controller: controller,
              hint: 'Say hi',
              maxLength: maxLength,
            ),
          ),
        ),
      ),
    ],
  );
  await tester.pumpAndSettle();
  return controller;
}

void main() {
  testWidgets('typing @a shows people and tapping inserts the handle', (
    tester,
  ) async {
    final adapter = _adapter();
    final controller = await _pumpField(tester, adapter);

    await tester.enterText(find.byType(TextField), 'Thanks @a');
    await tester.pump(mentionSearchDebounce);
    await tester.pumpAndSettle();

    expect(adapter.last.uri.path, '/users');
    expect(adapter.last.uri.queryParameters['query'], 'a');
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('@alan'), findsOneWidget);
    expect(find.text('@$demoUsername'), findsNothing);

    await tester.tap(find.text('@ada'));
    await tester.pumpAndSettle();

    expect(controller.text, 'Thanks @ada ');
    expect(controller.selection.baseOffset, controller.text.length);
    expect(find.byKey(const ValueKey('mention-suggestions')), findsNothing);
  });

  testWidgets('a mention that would exceed the max length is not inserted', (
    tester,
  ) async {
    final adapter = _adapter();
    final controller = await _pumpField(tester, adapter, maxLength: 10);

    await tester.enterText(find.byType(TextField), 'Thanks @a');
    await tester.pump(mentionSearchDebounce);
    await tester.pumpAndSettle();
    await tester.tap(find.text('@alan'));
    await tester.pumpAndSettle();

    expect(controller.text, 'Thanks @a');
  });

  testWidgets('an email does not search for people', (tester) async {
    final adapter = _adapter();
    await _pumpField(tester, adapter);

    await tester.enterText(find.byType(TextField), 'mail me at me@a');
    await tester.pump(mentionSearchDebounce);
    await tester.pumpAndSettle();

    expect(adapter.countFor('/users'), 0);
    expect(find.byKey(const ValueKey('mention-suggestions')), findsNothing);
  });

  testWidgets('the post composer body suggests people', (tester) async {
    useTallSurface(tester);
    final adapter = _adapter();
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(
            body: SingleChildScrollView(child: CreatePostForm()),
          ),
        ),
      ],
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(1), 'Reading with @al');
    await tester.pump(mentionSearchDebounce);
    await tester.pumpAndSettle();
    await tester.tap(find.text('@alan'));
    await tester.pumpAndSettle();

    final body = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(body.controller!.text, 'Reading with @alan ');
  });
}
