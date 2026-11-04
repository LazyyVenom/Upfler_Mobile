import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/progress_tab.dart';

import '../../../progress/progress_fixtures.dart';

const _profile = PublicProfile(name: 'Demo', username: 'demo', mine: true);

Widget _tab() => Scaffold(
  body: ListView(children: const [ProgressTab(profile: _profile, mine: true)]),
);

void main() {
  testWidgets('own progress tab shows trackers and habit analytics only', (
    tester,
  ) async {
    await tester.pumpWidget(
      await scopedApp(adapter: progressAdapter(), home: _tab()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Consistency Matrix'), findsOneWidget);
    expect(find.text('Book Chapters'), findsOneWidget);
    expect(find.text('Your Level'), findsNothing);
    expect(find.text('Recent Rewards'), findsNothing);
  });

  testWidgets('shows empty states when there are no habits or trackers', (
    tester,
  ) async {
    final adapter = progressAdapter(
      overview: {
        'start_date': '2026-10-05',
        'end_date': '2026-10-14',
        'habits': <Object?>[],
        'daily_summary': <Object?>[],
        'today': {'completed': 0, 'total': 0, 'rate': 0.0},
      },
      trackers: <Object?>[],
    );
    await tester.pumpWidget(await scopedApp(adapter: adapter, home: _tab()));
    await tester.pumpAndSettle();

    expect(find.text('No active habits yet.'), findsOneWidget);
    expect(find.text('No progress trackers yet'), findsOneWidget);
    expect(find.text('Create tracker'), findsOneWidget);
    expect(find.text('New'), findsNothing);
  });

  testWidgets('shows the error message and retry when trackers fail', (
    tester,
  ) async {
    final adapter = progressAdapter(
      trackersResponse: (500, {'detail': 'Trackers are down'}),
    );
    await tester.pumpWidget(await scopedApp(adapter: adapter, home: _tab()));
    await tester.pumpAndSettle();

    expect(find.text('Trackers are down'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
