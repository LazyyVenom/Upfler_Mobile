import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/core/watch/watch_bridge.dart';
import 'package:upfler_mobile/core/watch/watch_link.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/features/you/providers/profile_appearance_provider.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/interests_provider.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/fake_watch_bridge.dart';
import '../../../support/in_memory_watch_token_store.dart';

import '../../../support/test_app.dart';
import '../you_test_support.dart';

Future<ProviderContainer> _container(
  FakeResponderAdapter adapter, {
  UserMe? user,
  WatchBridge? bridge,
  WatchTokenStore? watchTokens,
}) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(
        adapter: adapter,
        watchBridge: bridge,
        watchTokens: watchTokens,
      ),
      sessionProvider.overrideWith(
        () => FakeSession(SessionState.signedIn(user ?? testUser())),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('setThemeMode updates the controller and persists the theme', () async {
    final adapter = FakeResponderAdapter(
      (options) => (200, {...meJson, 'theme': 'light'}),
    );
    final container = await _container(adapter);
    container.read(themeControllerProvider);

    await container.read(youActionsProvider).setThemeMode(ThemeMode.light);

    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
    final patch = adapter.requests.singleWhere((r) => r.method == 'PATCH');
    expect(requestPath(patch.path), '/users/me');
    expect(patch.data, {'theme': 'light'});
  });

  test('setThemeMode rolls back and rethrows when saving fails', () async {
    final adapter = FakeResponderAdapter((_) => (500, {'detail': 'boom'}));
    final container = await _container(adapter);
    container.read(themeControllerProvider);

    await expectLater(
      container.read(youActionsProvider).setThemeMode(ThemeMode.light),
      throwsA(anything),
    );

    expect(container.read(themeControllerProvider).mode, ThemeMode.dark);
  });

  test('setAccent sends the accent id and rolls back on failure', () async {
    final ok = FakeResponderAdapter(
      (_) => (200, {...meJson, 'accent_color': 'rose'}),
    );
    final container = await _container(ok);
    container.read(themeControllerProvider);

    await container.read(youActionsProvider).setAccent(AccentId.rose);

    expect(container.read(themeControllerProvider).accent, AccentId.rose);
    expect(ok.requests.single.data, {'accent_color': 'rose'});

    final failing = FakeResponderAdapter((_) => (500, {'detail': 'boom'}));
    final failingContainer = await _container(failing);
    failingContainer.read(themeControllerProvider);
    await expectLater(
      failingContainer.read(youActionsProvider).setAccent(AccentId.rose),
      throwsA(anything),
    );
    expect(
      failingContainer.read(themeControllerProvider).accent,
      AccentId.indigo,
    );
  });

  test('persistThemeMode saves a mode the toggle already applied', () async {
    final adapter = FakeResponderAdapter(
      (options) => (200, {...meJson, 'theme': 'light'}),
    );
    final container = await _container(adapter);
    container.read(themeControllerProvider.notifier).setMode(ThemeMode.light);

    await container
        .read(youActionsProvider)
        .persistThemeMode(ThemeMode.light, previous: ThemeMode.dark);

    expect(adapter.requests.single.data, {'theme': 'light'});
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
  });

  test(
    'persistThemeMode rolls back to the previous mode when saving fails',
    () async {
      final adapter = FakeResponderAdapter((_) => (500, {'detail': 'boom'}));
      final container = await _container(adapter);
      container.read(themeControllerProvider.notifier).setMode(ThemeMode.light);

      await expectLater(
        container
            .read(youActionsProvider)
            .persistThemeMode(ThemeMode.light, previous: ThemeMode.dark),
        throwsA(anything),
      );

      expect(container.read(themeControllerProvider).mode, ThemeMode.dark);
    },
  );

  test('persistAccent saves an accent the picker already applied', () async {
    final adapter = FakeResponderAdapter(
      (_) => (200, {...meJson, 'accent_color': 'rose'}),
    );
    final container = await _container(adapter);
    container.read(themeControllerProvider.notifier).setAccent(AccentId.rose);

    await container
        .read(youActionsProvider)
        .persistAccent(AccentId.rose, previous: AccentId.indigo);

    expect(adapter.requests.single.data, {'accent_color': 'rose'});
    expect(container.read(themeControllerProvider).accent, AccentId.rose);
  });

  test(
    'saveProfile sends only changed fields and clears blanks with null',
    () async {
      final adapter = FakeResponderAdapter((options) {
        final path = requestPath(options.path);
        if (options.method == 'PATCH') {
          return (200, {...meJson, 'last_name': null, 'bio': null});
        }
        if (options.method == 'PUT') {
          return (
            200,
            [
              {
                'id': 'a1',
                'platform': 'GITHUB',
                'url': 'https://github.com/ada',
              },
            ],
          );
        }
        if (path == '/categories' || path == '/users/interests/me') {
          return (
            200,
            {'items': [], 'total': 0, 'page': 1, 'size': 100, 'pages': 0},
          );
        }
        return (200, meJson);
      });
      final container = await _container(adapter);

      await container
          .read(youActionsProvider)
          .saveProfile(
            current: testUser(),
            draft: const ProfileDraft(
              firstName: ' Ada ',
              lastName: '  ',
              username: 'ADA',
              bio: '',
              countryCode: 'GB',
              timezone: 'Europe/London',
            ),
            social: const [],
          );

      final patch = adapter.requests.singleWhere((r) => r.method == 'PATCH');
      expect(patch.data, {'first_name': 'Ada', 'last_name': null, 'bio': null});
      expect(adapter.requests.any((r) => r.method == 'PUT'), isTrue);
    },
  );

  test(
    'changePassword keeps the session and re-mints the watch session',
    () async {
      final bridge = RecordingWatchBridge()..available = true;
      final watchTokens = InMemoryWatchTokenStore('old-watch-r');
      final adapter = FakeResponderAdapter((options) {
        return switch (requestPath(options.path)) {
          '/users/me/password' => (204, null),
          '/auth/device-token' => (
            200,
            {'access_token': 'watch-a', 'refresh_token': 'watch-r'},
          ),
          '/auth/logout' => (204, null),
          _ => (200, meJson),
        };
      });
      final container = await _container(
        adapter,
        bridge: bridge,
        watchTokens: watchTokens,
      );

      await container
          .read(youActionsProvider)
          .changePassword(
            hasPassword: true,
            currentPassword: 'old-password',
            newPassword: 'new-password',
          );
      for (var i = 0; i < 20; i++) {
        await Future<void>.delayed(Duration.zero);
      }

      final request = adapter.requests.firstWhere(
        (r) => requestPath(r.path) == '/users/me/password',
      );
      expect(request.data, {
        'current_password': 'old-password',
        'new_password': 'new-password',
      });
      expect(container.read(sessionProvider).isSignedIn, isTrue);
      expect(bridge.sessions.single.refresh, 'watch-r');
      expect(watchTokens.value, 'watch-r');
    },
  );

  test('profile appearance hydrates theme and accent from the user', () async {
    final adapter = FakeResponderAdapter((_) => (200, meJson));
    final container = await _container(
      adapter,
      user: testUser({'accent_color': 'rose', 'theme': 'light'}),
    );

    container.read(profileAppearanceSyncProvider);
    await Future<void>.delayed(Duration.zero);

    expect(container.read(themeControllerProvider).accent, AccentId.rose);
    expect(container.read(themeControllerProvider).mode, ThemeMode.light);
  });

  test('interests commit posts added and deletes removed categories', () async {
    final adapter = FakeResponderAdapter((options) {
      final path = requestPath(options.path);
      if (path == '/categories') {
        return (
          200,
          {
            'items': [
              {'id': 'c1', 'name': 'Fitness', 'icon_url': 'x'},
              {'id': 'c2', 'name': 'Reading', 'icon_url': 'y'},
            ],
            'total': 2,
            'page': 1,
            'size': 100,
            'pages': 1,
          },
        );
      }
      if (path == '/users/interests/me') {
        return (
          200,
          {
            'items': [
              {'id': 'c1', 'name': 'Fitness', 'icon_url': 'x'},
            ],
            'total': 1,
            'page': 1,
            'size': 100,
            'pages': 1,
          },
        );
      }
      return (200, null);
    });
    final container = await _container(adapter);

    await container.read(interestsProvider.future);
    container.read(interestsProvider.notifier)
      ..toggle('c1')
      ..toggle('c2');
    await container.read(interestsProvider.notifier).commit();

    final methods = adapter.requests
        .where((r) => requestPath(r.path).startsWith('/users/interests/c'))
        .map((r) => '${r.method} ${requestPath(r.path)}')
        .toList();
    expect(
      methods,
      unorderedEquals([
        'DELETE /users/interests/c1',
        'POST /users/interests/c2',
      ]),
    );
    expect(container.read(interestsProvider).value!.hasChanges, isFalse);
  });
}
