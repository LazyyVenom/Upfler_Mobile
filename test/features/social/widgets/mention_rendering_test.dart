import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/social/widgets/mention_text.dart';
import 'package:upfler_mobile/features/social/widgets/post_markdown_body.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Future<void> _pump(WidgetTester tester, Widget child) async {
  final router = GoRouter(
    initialLocation: '/feed',
    routes: [
      GoRoute(
        path: '/feed',
        builder: (context, state) => Scaffold(body: child),
        routes: [
          GoRoute(
            path: 'users/:username',
            builder: (context, state) => Scaffold(
              body: Text('PROFILE ${state.pathParameters['username']}'),
            ),
          ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: buildAppTheme(UiColors.light(), Brightness.light),
      routerConfig: router,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('PostMarkdownBody mentions', () {
    testWidgets('a resolved handle opens the profile', (tester) async {
      await _pump(
        tester,
        const PostMarkdownBody(
          data: 'Shout out to @ada and @ghost',
          mentions: ['ada'],
        ),
      );

      await tester.tapOnText(find.textRange.ofSubstring('@ada'));
      await tester.pumpAndSettle();

      expect(find.text('PROFILE ada'), findsOneWidget);
    });

    testWidgets('an unresolved handle stays plain text', (tester) async {
      await _pump(
        tester,
        const PostMarkdownBody(
          data: 'Shout out to @ada and @ghost',
          mentions: ['ada'],
        ),
      );

      await tester.tapOnText(find.textRange.ofSubstring('@ghost'));
      await tester.pumpAndSettle();

      expect(find.textContaining('PROFILE'), findsNothing);
    });

    testWidgets('handles inside code are not linked', (tester) async {
      await _pump(
        tester,
        const PostMarkdownBody(data: 'Run `@ada` now', mentions: ['ada']),
      );

      await tester.tapOnText(find.textRange.ofSubstring('@ada'));
      await tester.pumpAndSettle();

      expect(find.textContaining('PROFILE'), findsNothing);
    });
  });

  group('MentionText', () {
    testWidgets('links resolved handles only', (tester) async {
      await _pump(
        tester,
        const MentionText('Thanks @Ada, ping @ghost', mentions: ['ada']),
      );

      await tester.tapOnText(find.textRange.ofSubstring('@ghost'));
      await tester.pumpAndSettle();
      expect(find.textContaining('PROFILE'), findsNothing);

      await tester.tapOnText(find.textRange.ofSubstring('@Ada'));
      await tester.pumpAndSettle();
      expect(find.text('PROFILE ada'), findsOneWidget);
    });
  });
}
