import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/widgets/post_attachment_card.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

Future<void> _pump(
  WidgetTester tester,
  List<PostAttachment> attachments, {
  bool isOwnPost = true,
}) {
  return pumpSocialApp(
    tester,
    adapter: FakeResponderAdapter((_) => (200, null)),
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: ListView(
            children: [
              for (final attachment in attachments)
                PostAttachmentCard(
                  attachment: attachment,
                  authorUsername: 'ada',
                  isOwnPost: isOwnPost,
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

void main() {
  testWidgets('habit log shows progress against the target', (tester) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(
          type: 'HABIT_LOG',
          snapshot: {
            'habit_id': 'h1',
            'habit_name': 'Read',
            'logged_value': 20,
            'target_value': 30,
            'unit': 'pages',
            'streak_days': 4,
          },
        ),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('Read'), findsOneWidget);
    expect(find.textContaining('/30 pages'), findsOneWidget);

    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();
    expect(find.text('HABIT /feed/habits/h1'), findsOneWidget);
  });

  testWidgets('habit log on someone else\'s post opens their habit', (
    tester,
  ) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(
          type: 'HABIT_LOG',
          snapshot: {'habit_id': 'h1', 'habit_name': 'Read'},
        ),
      ),
    ], isOwnPost: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();
    expect(find.text('HABIT /feed/habits/h1?user=ada'), findsOneWidget);
  });

  testWidgets('learning shows its title and takeaway', (tester) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(
          type: 'LEARNING',
          learningId: 'l1',
          snapshot: {
            'title': 'Small steps',
            'takeaway': 'Consistency beats intensity.',
            'category': 'Mindset',
          },
        ),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('Small steps'), findsOneWidget);
    expect(find.text('#Mindset'), findsOneWidget);
    expect(find.textContaining('Consistency beats intensity.'), findsOneWidget);

    await tester.tap(find.text('Small steps'));
    await tester.pumpAndSettle();
    expect(find.text('LEARNING l1'), findsOneWidget);
    GoRouter.of(tester.element(find.text('LEARNING l1'))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Small steps'), findsOneWidget);
  });

  testWidgets('learning with only a title has no quote or badge', (
    tester,
  ) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(
          type: 'LEARNING',
          learningId: 'l1',
          snapshot: {
            'title': 'Small steps',
            'takeaway': null,
            'category': null,
          },
        ),
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('Small steps'), findsOneWidget);
    expect(find.textContaining('"'), findsNothing);
    expect(find.textContaining('#'), findsNothing);
  });

  testWidgets('learning without an id opens the author learnings tab', (
    tester,
  ) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(type: 'LEARNING', snapshot: {'title': 'Small steps'}),
      ),
    ], isOwnPost: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Small steps'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada tab=learnings'), findsOneWidget);
  });

  testWidgets('goal opens the author goals tab and task the author profile', (
    tester,
  ) async {
    await _pump(tester, [
      PostAttachment.fromJson(attachmentJson(type: 'GOAL', id: 'g')),
      PostAttachment.fromJson(attachmentJson(type: 'TASK', id: 't')),
    ], isOwnPost: false);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Goal Milestone'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada tab=goals'), findsOneWidget);
    GoRouter.of(tester.element(find.text('PROFILE ada tab=goals'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Completed Task'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada'), findsOneWidget);
  });

  testWidgets('own task opens the tasks segment', (tester) async {
    await _pump(tester, [
      PostAttachment.fromJson(attachmentJson(type: 'TASK', id: 't')),
    ]);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Completed Task'));
    await tester.pumpAndSettle();
    expect(find.text('TODAY PAGE /today?tab=tasks'), findsOneWidget);
  });

  testWidgets('goal and task fall back to their default labels', (
    tester,
  ) async {
    await _pump(tester, [
      PostAttachment.fromJson(attachmentJson(type: 'GOAL', id: 'g')),
      PostAttachment.fromJson(attachmentJson(type: 'TASK', id: 't')),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('Goal Milestone'), findsOneWidget);
    expect(find.text('Milestone'), findsOneWidget);
    expect(find.text('Completed Task'), findsOneWidget);
  });
}
