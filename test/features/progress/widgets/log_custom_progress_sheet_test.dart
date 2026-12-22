import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/progress/widgets/log_custom_progress_sheet.dart';

import '../../auth/auth_fonts.dart';
import '../progress_fixtures.dart';

void main() {
  testWidgets('shows the tracker once and saves an added amount', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(402, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(loadAuthFonts);
    final adapter = progressAdapter();
    await tester.pumpWidget(
      await scopedApp(
        adapter: adapter,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => showLogCustomProgressSheet(context, 't1'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Book Chapters'), findsOneWidget);
    expect(find.text('5 / 20 Chapters'), findsOneWidget);
    expect(find.text('25%'), findsOneWidget);
    expect(find.text('Set total'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '3');
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect(post.path, '/progress-trackers/t1/entries');
    expect(post.data, containsPair('amount', 3.0));
  });
}
