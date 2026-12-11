import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/learnings/learnings_routes.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

import '../../support/fake_responder_adapter.dart';
import '../social/support/social_test_support.dart';

Map<String, dynamic> learningJson({
  bool isOwner = false,
  String publishingType = 'PUBLIC',
  String? takeaway = 'Consistency beats intensity.',
  String? category = 'Mindset',
}) => {
  'id': 'l1',
  'title': 'Small steps',
  'takeaway': takeaway,
  'category': category,
  'publishing_type': publishingType,
  'created_at': '2026-10-14T09:00:00Z',
  'updated_at': '2026-10-14T09:00:00Z',
  'author': {
    'username': isOwner ? demoUsername : 'ada',
    'name': isOwner ? 'Demo' : 'Ada Lovelace',
    'avatar_url': null,
    'level': 4,
    'tier_name': 'Scout',
  },
  'is_owner': isOwner,
};

FakeResponderAdapter _adapter(FakeResponder detail) {
  return FakeResponderAdapter((options) {
    if (options.path == '/learnings/l1') return detail(options);
    if (options.path == '/learnings') return (200, pageJson(const []));
    return (200, null);
  });
}

Future<void> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  bool signedIn = true,
}) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    location: '/l/l1',
    routes: learningsRoutes,
    signedIn: signedIn,
  );
}

void main() {
  testWidgets('shows a skeleton while loading', (tester) async {
    final pending = Completer<(int, Object?)>();
    await _pump(tester, _adapter((_) => pending.future));
    await tester.pump();

    expect(find.byType(UiSkeletonPost), findsOneWidget);
    expect(find.text('Small steps'), findsNothing);

    pending.complete((200, learningJson()));
    await tester.pumpAndSettle();
    expect(find.text('Small steps'), findsOneWidget);
  });

  testWidgets('shows a learning with only a title', (tester) async {
    await _pump(
      tester,
      _adapter((_) => (200, learningJson(takeaway: null, category: null))),
    );
    await tester.pumpAndSettle();

    expect(find.text('Small steps'), findsOneWidget);
    expect(find.textContaining('"'), findsNothing);
    expect(find.textContaining('#'), findsNothing);
  });

  testWidgets('shows someone else\'s learning without owner actions', (
    tester,
  ) async {
    await _pump(tester, _adapter((_) => (200, learningJson())));
    await tester.pumpAndSettle();

    expect(find.text('Learning'), findsOneWidget);
    expect(find.text('Small steps'), findsOneWidget);
    expect(find.text('#Mindset'), findsOneWidget);
    expect(find.text('"Consistency beats intensity."'), findsOneWidget);
    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('Saved Oct 14, 2026'), findsOneWidget);
    expect(find.bySemanticsLabel('Copy link'), findsOneWidget);
    expect(find.bySemanticsLabel('Edit learning'), findsNothing);
    expect(find.bySemanticsLabel('Delete learning'), findsNothing);
    expect(find.byType(UiPublishingBadge), findsNothing);

    await tester.tap(find.text('@ada'));
    await tester.pumpAndSettle();
    expect(find.text('PROFILE ada'), findsOneWidget);
  });

  testWidgets('copy link puts the public short link on the clipboard', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await _pump(tester, _adapter((_) => (200, learningJson())));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Copy link'));
    await tester.pumpAndSettle();

    expect(copied, 'https://upfler.com/l/l1');
    expect(find.text('Link copied'), findsNothing);
    expect(find.bySemanticsLabel('Link copied'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.bySemanticsLabel('Copy link'), findsOneWidget);
  });

  testWidgets('owner sees visibility and can delete the learning', (
    tester,
  ) async {
    final adapter = _adapter(
      (options) => options.method == 'DELETE'
          ? (204, null)
          : (200, learningJson(isOwner: true, publishingType: 'PRIVATE')),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.byType(UiPublishingBadge), findsOneWidget);
    expect(find.bySemanticsLabel('Edit learning'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Delete learning'));
    await tester.pumpAndSettle();
    expect(find.text('Delete "Small steps"?'), findsOneWidget);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(
      adapter.requests.where(
        (r) => r.method == 'DELETE' && r.path == '/learnings/l1',
      ),
      hasLength(1),
    );
    expect(find.text('FEED PAGE'), findsOneWidget);
  });

  testWidgets('owner can open the edit sheet prefilled', (tester) async {
    await _pump(tester, _adapter((_) => (200, learningJson(isOwner: true))));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Edit learning'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Learning'), findsOneWidget);
    expect(find.text('Save Learning'), findsOneWidget);
  });

  testWidgets('saving an edit reloads the detail', (tester) async {
    final adapter = _adapter(
      (options) => options.method == 'PATCH'
          ? (
              200,
              {
                ...learningJson(isOwner: true),
                'user_id': 'u1',
                'title': 'Smaller steps',
              },
            )
          : (200, learningJson(isOwner: true)),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Edit learning'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Learning'));
    await tester.pumpAndSettle();

    expect(adapter.requests.where((r) => r.method == 'PATCH'), hasLength(1));
    expect(
      adapter.requests.where(
        (r) => r.method == 'GET' && r.path == '/learnings/l1',
      ),
      hasLength(2),
    );
  });

  testWidgets('a missing learning shows the unavailable state', (tester) async {
    await _pump(
      tester,
      _adapter((_) => (404, {'detail': 'Learning not found'})),
      signedIn: false,
    );
    await tester.pumpAndSettle();

    expect(find.text('This learning is not available'), findsOneWidget);
    expect(find.text('Go to UpFler'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
    expect(find.bySemanticsLabel('Copy link'), findsNothing);
  });

  testWidgets('a failed load can be retried', (tester) async {
    var calls = 0;
    await _pump(
      tester,
      _adapter((_) {
        calls++;
        return calls == 1
            ? (500, {'detail': 'Server error'})
            : (200, learningJson());
      }),
    );
    await tester.pumpAndSettle();

    expect(find.text('Retry'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Small steps'), findsOneWidget);
  });
}
