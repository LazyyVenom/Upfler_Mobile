import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/screens/settings_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/external_links.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../you_test_support.dart';

class _RecordingSession extends FakeSession {
  _RecordingSession(super.initial);

  static int logouts = 0;
  static final tracked = <bool>[];

  @override
  Future<void> logout({bool track = true}) async {
    logouts += 1;
    tracked.add(track);
  }
}

Future<void> _pump(WidgetTester tester, {LinkOpener? opener}) async {
  _RecordingSession.logouts = 0;
  _RecordingSession.tracked.clear();
  await tester.binding.setSurfaceSize(const Size(800, 2000));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final adapter = FakeResponderAdapter((options) => (200, meJson));
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        sessionProvider.overrideWith(
          () => _RecordingSession(SessionState.signedIn(testUser())),
        ),
        if (opener != null) linkOpenerProvider.overrideWithValue(opener),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        home: const SettingsScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  testWidgets('shows both groups with every item', (tester) async {
    await _pump(tester);

    expect(find.text('YOUR STUFF'), findsOneWidget);
    expect(find.text('ACCOUNT'), findsOneWidget);
    for (final title in [
      'Pets',
      'Saved',
      'Profile details',
      'Timezone',
      'Theme & accent',
      'Notifications',
      'Log out',
      'Delete account',
    ]) {
      expect(find.text(title), findsOneWidget, reason: title);
    }
    expect(find.text('Goals'), findsNothing);
    expect(find.text('GMT'), findsOneWidget);
  });

  testWidgets('log out asks to confirm before signing out', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Log out?'), findsOneWidget);
    expect(_RecordingSession.logouts, 0);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(_RecordingSession.logouts, 0);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(UiButton, 'Log out'));
    await tester.pumpAndSettle();
    expect(_RecordingSession.logouts, 1);
    expect(_RecordingSession.tracked, [true]);
  });

  testWidgets('deleting the account signs out without a logout event', (
    tester,
  ) async {
    await _pump(tester);

    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        "This permanently deletes your habits, streaks, XP and posts, and it can't be undone.",
      ),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'secret-password');
    await tester.pump();
    await tester.tap(find.text('Permanently Delete'));
    await tester.pumpAndSettle();

    expect(_RecordingSession.tracked, [false]);
  });

  testWidgets('opens support and legal pages from About', (tester) async {
    final opened = <Uri>[];
    await _pump(
      tester,
      opener: (uri) async {
        opened.add(uri);
        return true;
      },
    );

    expect(find.text('ABOUT'), findsOneWidget);
    for (final title in ['Support', 'Privacy Policy', 'Terms of Service']) {
      await tester.tap(find.text(title));
      await tester.pump();
    }

    expect(opened, [supportUri, privacyUri, termsUri]);
  });

  testWidgets('tells the user when a link cannot open', (tester) async {
    await _pump(tester, opener: (uri) async => false);

    await tester.tap(find.text('Privacy Policy'));
    await tester.pump();

    expect(find.text('Could not open link'), findsOneWidget);
  });
}
