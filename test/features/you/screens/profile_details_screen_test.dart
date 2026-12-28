import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/screens/profile_details_screen.dart';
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

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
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
        home: const ProfileDetailsScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  testWidgets('shows the profile, interests and social sections', (
    tester,
  ) async {
    await _pump(tester, _adapter());

    expect(find.text('Profile details'), findsOneWidget);
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Interests'), findsOneWidget);
    expect(find.text('Links'), findsOneWidget);
    expect(find.text('Fitness'), findsOneWidget);
  });

  testWidgets('saving sends the profile patch with the edited name', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.enterText(find.widgetWithText(TextField, 'Ada'), 'Grace');
    await tester.pump();
    await tester.tap(find.text('Save'));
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
    await _pump(tester, _adapter(patchStatus: 500));

    await tester.enterText(find.widgetWithText(TextField, 'Ada'), 'Grace');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('nope'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('save does nothing until something changes', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);

    await tester.tap(find.text('Save'), warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 50));

    expect(adapter.requests.where((r) => r.method == 'PATCH'), isEmpty);
  });

  testWidgets('leaving with unsaved changes asks first', (tester) async {
    await _pump(tester, _adapter());
    await tester.enterText(find.widgetWithText(TextField, 'Ada'), 'Grace');
    await tester.pump();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Discard unsaved changes?'), findsOneWidget);
  });
}
