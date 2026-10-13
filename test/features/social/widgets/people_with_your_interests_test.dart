import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/people_with_your_interests.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

Map<String, dynamic> _person(String username, String name) => {
  'username': username,
  'name': name,
  'avatar_url': null,
  'bio': null,
  'xp_points': 0,
};

FakeResponderAdapter _adapter({int? followStatus}) {
  return FakeResponderAdapter((options) {
    if (options.path == '/users/suggested') {
      return (
        200,
        pageJson([
          _person('demo', 'Demo'),
          _person('ada', 'Ada Lovelace'),
          _person('grace', 'Grace Hopper'),
        ]),
      );
    }
    if (options.path == '/users') {
      return (
        200,
        pageJson([
          {
            'username': 'grace',
            'first_name': 'Grace',
            'last_name': 'Hopper',
            'avatar_url': null,
          },
        ]),
      );
    }
    if (options.method == 'PUT' || options.method == 'DELETE') {
      return followStatus != null
          ? (followStatus, {'detail': 'Nope'})
          : (200, null);
    }
    return (200, null);
  });
}

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) {
  return pumpSocialApp(
    tester,
    adapter: adapter,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(
          body: SingleChildScrollView(child: PeopleWithYourInterests()),
        ),
      ),
    ],
  );
}

void main() {
  testWidgets('lists suggestions without the signed-in user', (tester) async {
    await _pump(tester, _adapter());
    await tester.pumpAndSettle();

    expect(find.text('Cool People'), findsOneWidget);
    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('@demo'), findsNothing);
  });

  testWidgets('following calls the follow endpoint and updates the button', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow').first);
    await tester.pumpAndSettle();

    final follow = adapter.requests.firstWhere((r) => r.method == 'PUT');
    expect(follow.path, '/users/me/following/ada');
    expect(find.text('Following'), findsOneWidget);
  });

  testWidgets('a failed follow rolls back and shows the error', (tester) async {
    await _pump(tester, _adapter(followStatus: 500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow').first);
    await tester.pumpAndSettle();

    expect(find.text('Nope'), findsOneWidget);
    expect(find.text('Following'), findsNothing);
    expect(find.text('Follow'), findsNWidgets(2));
  });

  testWidgets('typing searches people after a short pause', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'gr');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    final search = adapter.requests.firstWhere((r) => r.path == '/users');
    expect(search.queryParameters['query'], 'gr');
    expect(find.text('Grace Hopper'), findsNWidgets(2));
  });
}
