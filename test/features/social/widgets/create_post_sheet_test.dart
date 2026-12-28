import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

const _hint = 'Add a title, text or an attachment';

Future<void> _pumpForm(
  WidgetTester tester,
  FakeResponderAdapter adapter,
) async {
  useTallSurface(tester);
  await pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: Text('HOME')),
        routes: [
          GoRoute(
            path: 'compose',
            builder: (context, state) => const Scaffold(
              body: SingleChildScrollView(child: CreatePostForm()),
            ),
          ),
        ],
      ),
    ],
    location: '/compose',
  );
  await tester.pumpAndSettle();
}

UiButton _publishButton(WidgetTester tester) =>
    tester.widget<UiButton>(find.widgetWithText(UiButton, 'Post'));

Finder get _titleField => find.byType(TextField).at(0);
Finder get _contentField => find.byType(TextField).at(1);

void main() {
  testWidgets('starts typing in the title', (tester) async {
    await _pumpForm(
      tester,
      FakeResponderAdapter((_) => (200, pageJson(<Object>[]))),
    );

    tester.testTextInput.enterText('My title');
    await tester.pump();

    expect(tester.widget<TextField>(_titleField).controller?.text, 'My title');
  });

  testWidgets('markdown toolbar inserts bold markup at the cursor', (
    tester,
  ) async {
    await _pumpForm(
      tester,
      FakeResponderAdapter((_) => (200, pageJson(<Object>[]))),
    );

    await tester.enterText(_contentField, 'Hello');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Bold'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(_contentField);
    expect(field.controller?.text, 'Hello**text**');
  });

  testWidgets('publish stays disabled with a hint until title or text', (
    tester,
  ) async {
    await _pumpForm(
      tester,
      FakeResponderAdapter((_) => (200, pageJson(<Object>[]))),
    );

    expect(_publishButton(tester).onPressed, isNull);
    expect(find.text(_hint), findsOneWidget);

    await tester.enterText(_titleField, '   ');
    await tester.enterText(_contentField, '  \n ');
    await tester.pumpAndSettle();
    expect(_publishButton(tester).onPressed, isNull);

    await tester.enterText(_titleField, 'Week 3');
    await tester.pumpAndSettle();
    expect(_publishButton(tester).onPressed, isNotNull);
    expect(find.text(_hint), findsNothing);

    await tester.enterText(_titleField, '');
    await tester.enterText(_contentField, 'Read 20 pages');
    await tester.pumpAndSettle();
    expect(_publishButton(tester).onPressed, isNotNull);
  });

  testWidgets('a title-only post sends trimmed title and empty content', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, postJson(title: 'Week 3', content: ''));
      }
      return (200, pageJson(<Object>[]));
    });
    await _pumpForm(tester, adapter);

    await tester.enterText(_titleField, '  Week 3  ');
    await tester.enterText(_contentField, '   ');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(UiButton, 'Post'));
    await tester.pumpAndSettle();

    final post = adapter.requests.singleWhere((r) => r.method == 'POST');
    final body = post.json! as Map<String, dynamic>;
    expect(body['title'], 'Week 3');
    expect(body['content'], '');
  });

  testWidgets('attaches a new learning with only a title', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/learnings/me/categories') {
        return (
          200,
          {
            'items': ['Mindset'],
          },
        );
      }
      if (options.method == 'POST') {
        return (201, postJson(title: 'Week 3', content: ''));
      }
      return (200, pageJson(<Object>[]));
    });
    await _pumpForm(tester, adapter);

    await tester.tap(find.text('+ Learning'));
    await tester.pumpAndSettle();
    final attach = find.widgetWithText(UiButton, 'Attach');
    expect(tester.widget<UiButton>(attach).onPressed, isNull);
    expect(find.text('Takeaway (optional)'), findsOneWidget);
    expect(find.text('Mindset'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(2), ' Plan tonight ');
    await tester.pumpAndSettle();
    expect(tester.widget<UiButton>(attach).onPressed, isNotNull);
    await tester.tap(attach);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(UiButton, 'Post'));
    await tester.pumpAndSettle();

    final post = adapter.requests.singleWhere((r) => r.method == 'POST');
    final body = post.json! as Map<String, dynamic>;
    final attachment = (body['attachments'] as List).single as Map;
    expect(attachment['new_learning'], {
      'title': 'Plan tonight',
      'takeaway': null,
      'category': null,
    });
  });

  testWidgets('attachment panel opens and closes from its chip', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final adapter = FakeResponderAdapter((_) => (200, pageJson(<Object>[])));
    await _pumpForm(tester, adapter);

    await tester.tap(find.text('+ Goal'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(UiButton, 'Attach'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Goal\\nChoose')), findsOneWidget);

    await tester.tap(find.text('+ Goal'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(UiButton, 'Attach'), findsNothing);
    semantics.dispose();
  });

  testWidgets('the visibility toggle is announced as Audience', (tester) async {
    final semantics = tester.ensureSemantics();
    final adapter = FakeResponderAdapter((_) => (200, pageJson(<Object>[])));
    await _pumpForm(tester, adapter);

    expect(find.bySemanticsLabel('Audience'), findsOneWidget);
    expect(find.bySemanticsLabel('Public'), findsOneWidget);
    semantics.dispose();
  });
}
