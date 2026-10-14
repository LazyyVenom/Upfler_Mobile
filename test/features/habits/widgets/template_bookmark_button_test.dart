import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/bookmarks/data/bookmarks_repository.dart';
import 'package:upfler_mobile/features/habits/widgets/template_bookmark_button.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../social/support/social_test_support.dart';
import '../../../support/settle.dart';

void main() {
  testWidgets('tapping the template bookmark saves and then removes it', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter(
      (options) =>
          options.method == 'GET' ? (200, pageJson(<Object>[])) : (200, null),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bookmarksRepositoryProvider.overrideWithValue(
            BookmarksRepository(buildFakeDio(adapter)),
          ),
          currentUsernameProvider.overrideWithValue(demoUsername),
        ],
        child: MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: const Scaffold(body: TemplateBookmarkButton(templateId: 't9')),
        ),
      ),
    );
    await settleWidgets(tester);
    expect(find.bySemanticsLabel('Save template'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Save template'));
    await settleWidgets(tester);
    expect(find.bySemanticsLabel('Saved'), findsOneWidget);
    expect(adapter.requests.last.method, 'PUT');
    expect(adapter.requests.last.path, '/bookmarks/HABIT_TEMPLATE/t9');

    await tester.tap(find.bySemanticsLabel('Saved'));
    await settleWidgets(tester);
    expect(find.bySemanticsLabel('Save template'), findsOneWidget);
    expect(adapter.requests.last.method, 'DELETE');
  });
}
