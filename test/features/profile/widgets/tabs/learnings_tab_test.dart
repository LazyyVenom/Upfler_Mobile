import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/learnings_tab.dart';

import '../../../../support/fake_responder_adapter.dart';
import '../../../progress/progress_fixtures.dart';

final _learningJson = {
  'id': 'l1',
  'user_id': 'u1',
  'title': 'Consensus',
  'takeaway': 'Quorums overlap',
  'category': 'System Design',
  'publishing_type': 'PRIVATE',
  'created_at': '2026-10-01T00:00:00Z',
  'updated_at': '2026-10-01T00:00:00Z',
  'rewards': null,
};

FakeResponderAdapter _adapter({(int, Object?)? listResponse}) {
  return FakeResponderAdapter((options) {
    if (options.path == '/learnings' && options.method == 'GET') {
      return listResponse ??
          (
            200,
            {
              'items': [_learningJson],
              'total': 1,
              'page': 1,
              'size': 100,
              'pages': 1,
            },
          );
    }
    if (options.path == '/learnings' && options.method == 'POST') {
      return (
        200,
        {
          ..._learningJson,
          'id': 'l2',
          'title': 'Caching',
          'takeaway': 'Invalidate carefully',
          'category': 'Backend',
        },
      );
    }
    if (options.path == '/learnings/l1' && options.method == 'DELETE') {
      return (200, null);
    }
    if (options.path == '/xp/me') return (200, xpJson);
    return (404, {'detail': 'not found'});
  });
}

const _profile = PublicProfile(name: 'Demo', username: 'demo', mine: true);

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
  await tester.pumpWidget(
    await scopedApp(
      adapter: adapter,
      home: Scaffold(
        body: ListView(
          children: const [LearningsTab(profile: _profile, mine: true)],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _icon(FaIconData icon) => find.byWidgetPredicate(
  (w) => w is FaIcon && w.icon?.codePoint == icon.codePoint,
);

void main() {
  testWidgets('lists own learnings with the visibility icon', (tester) async {
    await _pump(tester, _adapter());

    expect(find.text('Consensus'), findsOneWidget);
    expect(find.text('"Quorums overlap"'), findsOneWidget);
    expect(find.text('#System Design'), findsOneWidget);
    expect(_icon(FontAwesomeIcons.lock), findsOneWidget);
  });

  testWidgets('shows an error message when loading fails', (tester) async {
    await _pump(
      tester,
      _adapter(listResponse: (500, {'detail': 'Learnings are down'})),
    );

    expect(find.text('Learnings are down'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('creates a learning through the form sheet', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.tap(find.text('New learning'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Caching');
    await tester.enterText(fields.at(1), 'Backend');
    await tester.enterText(fields.at(2), 'Invalidate carefully');
    await tester.pump();
    await tester.tap(find.text('Friends'));
    await tester.pump();
    await tester.tap(find.text('Save Learning'));
    await tester.pumpAndSettle();

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect(post.path, '/learnings');
    expect((post.json as Map)['publishing_type'], 'FRIENDS');
    expect(find.text('Caching'), findsOneWidget);
  });

  testWidgets('deletes a learning after confirmation', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.tap(_icon(FontAwesomeIcons.trash));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(
      adapter.requests.any(
        (r) => r.method == 'DELETE' && r.path == '/learnings/l1',
      ),
      isTrue,
    );
    expect(find.text('Consensus'), findsNothing);
  });
}
