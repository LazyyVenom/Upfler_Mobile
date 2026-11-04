import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/widgets/user_avatar.dart';
import 'package:upfler_mobile/features/you/screens/you_screen.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';

import '../../../support/test_app.dart';
import '../you_test_support.dart';

Map<String, Object?> _page(List<Object?> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

FakeResponderAdapter _adapter({int patchStatus = 200}) {
  return FakeResponderAdapter((options) {
    final path = requestPath(options.path);
    if (path == '/categories') {
      return (
        200,
        _page([
          {'id': 'c1', 'name': 'Fitness', 'icon_url': 'x'},
        ]),
      );
    }
    if (path == '/users/interests/me') {
      return (200, _page([]));
    }
    if (path == '/users/me/notification-preferences') {
      return (200, {'social_alerts': true, 'streak_reminders': true});
    }
    if (path == '/users/me' && options.method == 'PATCH') {
      return patchStatus == 200
          ? (200, meJson)
          : (patchStatus, {'detail': 'nope'});
    }
    if (path == '/users/me/social-profiles') {
      return (
        200,
        [
          {'id': 'a1', 'platform': 'GITHUB', 'url': 'https://github.com/ada'},
        ],
      );
    }
    return (200, meJson);
  });
}

Future<void> _pumpYou(WidgetTester tester, FakeResponderAdapter adapter) async {
  await tester.binding.setSurfaceSize(const Size(800, 6000));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        sessionProvider.overrideWith(
          () => FakeSession(SessionState.signedIn(testUser())),
        ),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        home: const YouScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  testWidgets('renders the profile header and settings sections', (
    tester,
  ) async {
    await _pumpYou(tester, _adapter());

    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('1,250 XP'), findsOneWidget);
    expect(find.text('Public Profile Details'), findsOneWidget);
    expect(find.text('Interests & Focus Areas'), findsOneWidget);
    expect(find.text('Social Profiles & Links'), findsOneWidget);
    expect(find.text('Appearance & Theme'), findsOneWidget);
    expect(find.text('Notification Preferences'), findsOneWidget);
    expect(find.text('Danger Zone'), findsOneWidget);
    expect(find.text('Fitness'), findsOneWidget);
  });

  testWidgets('shows one avatar with a badge that opens the studio', (
    tester,
  ) async {
    await _pumpYou(tester, _adapter());

    expect(find.byType(UserAvatar), findsOneWidget);
    expect(find.text('Custom Pixel Avatar'), findsNothing);
    expect(find.text('Save Avatar'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('avatar-edit-badge')));
    await tester.pumpAndSettle();
    expect(find.text('Save Avatar'), findsOneWidget);
  });

  testWidgets('saving sends the profile patch with the edited name', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pumpYou(tester, adapter);

    await tester.enterText(find.widgetWithText(TextField, 'Ada'), 'Grace');
    await tester.tap(find.text('Save Changes'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    final patch = adapter.requests.singleWhere(
      (r) => r.method == 'PATCH' && requestPath(r.path) == '/users/me',
    );
    expect(patch.data, containsPair('first_name', 'Grace'));
    expect(patch.data, containsPair('last_name', 'Lovelace'));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed save shows an error toast', (tester) async {
    await _pumpYou(tester, _adapter(patchStatus: 500));

    await tester.tap(find.text('Save Changes'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('nope'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });
}
