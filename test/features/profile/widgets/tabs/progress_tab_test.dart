import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/progress_tab.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';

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

    expect(find.text('Consistency'), findsOneWidget);
    expect(find.text('Book Chapters'), findsOneWidget);
    expect(find.text('0/1 done'), findsOneWidget);
    expect(find.text('Active Habits'), findsNothing);
    expect(find.text('Pending today'), findsNothing);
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

    expect(find.text('No active habits yet'), findsOneWidget);
    expect(find.text('No progress trackers yet'), findsOneWidget);
    expect(find.text('Trackers'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('shows the error message and retry when trackers fail', (
    tester,
  ) async {
    final adapter = progressAdapter(
      trackersResponse: (500, {'detail': 'Trackers are down'}),
    );
    await tester.pumpWidget(await scopedApp(adapter: adapter, home: _tab()));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('a grid row opens the habit and a cell shows the day', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: youPath,
      routes: [
        nativeRoute(
          path: youPath,
          builder: (context, state) => _tab(),
          routes: [
            nativeRoute(
              path: 'habits/:habit_id',
              builder: (context, state) => Scaffold(
                body: Text('habit ${state.pathParameters['habit_id']}'),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      await scopedApp(
        adapter: progressAdapter(),
        home: Router<Object>.withConfig(config: router),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(FontAwesomeIcons.check.data).first);
    await tester.pumpAndSettle();
    expect(find.text('Read · Oct 5 · 10/10 pages (100%)'), findsOneWidget);
    expect(find.text('habit h1'), findsNothing);

    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();
    expect(find.text('habit h1'), findsOneWidget);
    expect(router.state.uri.path, '$youPath/habits/h1');
  });
}
