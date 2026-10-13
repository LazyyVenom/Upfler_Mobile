import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/models/post_attachment.dart';
import 'package:upfler_mobile/features/social/widgets/post_attachment_card.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

Future<void> _pump(WidgetTester tester, List<PostAttachment> attachments) {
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
                PostAttachmentCard(attachment: attachment),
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
    expect(find.text('HABIT PAGE'), findsOneWidget);
  });

  testWidgets('learning shows its title and takeaway', (tester) async {
    await _pump(tester, [
      PostAttachment.fromJson(
        attachmentJson(
          type: 'LEARNING',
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
    expect(find.text('LEARNINGS PAGE'), findsOneWidget);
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
