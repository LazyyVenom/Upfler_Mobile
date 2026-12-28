import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

void main() {
  testWidgets('loads the feed again once the username arrives', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([postJson(id: 'a', content: 'First win')])),
    );
    await pumpSocialApp(
      tester,
      adapter: adapter,
      extraOverrides: [switchableUsername],
      routes: [
        GoRoute(path: '/', builder: (context, state) => const FeedTestPage()),
      ],
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(FeedTestPage)),
    );
    switchAccount(container, 'bob');
    await tester.pumpAndSettle();

    expect(find.text('First win'), findsOneWidget);
    expect(find.text('No posts yet'), findsNothing);
    expect(adapter.requests, hasLength(2));
  });

  testWidgets('shows loading, then the posts', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (200, pageJson([postJson(id: 'a', content: 'First win')])),
    );
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(path: '/', builder: (context, state) => const FeedTestPage()),
      ],
    );
    await tester.pump();
    expect(find.byType(UiSkeletonPost), findsWidgets);

    await tester.pumpAndSettle();
    expect(find.text('First win'), findsOneWidget);
    expect(adapter.requests.single.queryParameters['filter'], 'all');
  });

  testWidgets('empty mine filter offers a new post', (tester) async {
    final adapter = FakeResponderAdapter((_) => (200, pageJson(<Object>[])));
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(path: '/', builder: (context, state) => const FeedTestPage()),
      ],
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mine'));
    await tester.pumpAndSettle();

    expect(adapter.requests.last.queryParameters['filter'], 'my_logs');
    expect(find.text('No posts yet'), findsOneWidget);
    expect(find.text('New post'), findsOneWidget);
  });

  testWidgets('a failed load shows the error and retries', (tester) async {
    var calls = 0;
    final adapter = FakeResponderAdapter((_) {
      calls++;
      if (calls == 1) return (500, {'detail': 'Feed is down'});
      return (200, pageJson([postJson(id: 'ok', content: 'Back online')]));
    });
    await pumpSocialApp(
      tester,
      adapter: adapter,
      routes: [
        GoRoute(path: '/', builder: (context, state) => const FeedTestPage()),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(
      find.byKey(const ValueKey('failure-inline-couldNotLoad')),
      findsOneWidget,
    );
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(calls, 2);
    expect(find.text('Back online'), findsOneWidget);
  });
}
