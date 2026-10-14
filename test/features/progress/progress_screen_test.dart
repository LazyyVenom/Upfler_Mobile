import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/progress/screens/progress_screen.dart';

import 'progress_fixtures.dart';

void main() {
  testWidgets('renders analytics, trackers and XP after loading', (
    tester,
  ) async {
    final adapter = progressAdapter();
    await tester.pumpWidget(
      await scopedApp(adapter: adapter, home: const ProgressScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Consistency Matrix'), findsOneWidget);
    expect(find.text('Book Chapters'), findsOneWidget);
    expect(find.text('Your Level'), findsOneWidget);
    expect(find.text('Recent Rewards'), findsOneWidget);
    expect(find.text('No rewards yet'), findsOneWidget);
    expect(find.text('340 XP'), findsOneWidget);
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
    await tester.pumpWidget(
      await scopedApp(adapter: adapter, home: const ProgressScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('No active habits yet.'), findsOneWidget);
    expect(find.text('No progress trackers yet'), findsOneWidget);
  });

  testWidgets('shows the error message and retry when trackers fail', (
    tester,
  ) async {
    final adapter = progressAdapter(
      trackersResponse: (500, {'detail': 'Trackers are down'}),
    );
    await tester.pumpWidget(
      await scopedApp(adapter: adapter, home: const ProgressScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Trackers are down'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
