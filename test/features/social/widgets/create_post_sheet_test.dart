import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';

import '../../../support/fake_responder_adapter.dart';
import '../support/social_test_support.dart';

void main() {
  testWidgets('markdown toolbar inserts bold markup at the cursor', (
    tester,
  ) async {
    useTallSurface(tester);
    await pumpSocialApp(
      tester,
      adapter: FakeResponderAdapter((_) => (200, pageJson(<Object>[]))),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(
            body: SingleChildScrollView(child: CreatePostForm()),
          ),
        ),
      ],
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(1), 'Hello');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Bold'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(field.controller?.text, 'Hello**text**');
  });
}
