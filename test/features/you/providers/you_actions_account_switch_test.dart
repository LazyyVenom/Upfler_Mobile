import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/you/models/profile_draft.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../you_test_support.dart';

void main() {
  Future<ProviderContainer> containerWith(FakeResponderAdapter adapter) async {
    final container = ProviderContainer(
      overrides: [
        ...await testOverrides(adapter: adapter),
        sessionProvider.overrideWith(
          () => FakeSession(SessionState.signedIn(testUser())),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('setThemeMode response from the previous account is not applied to the new account', () async {
    final patchSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (!patchSent.isCompleted) patchSent.complete();
      await gate.future;
      return (200, meJson);
    });
    final container = await containerWith(adapter);
    container.read(sessionProvider);

    final saving = container
        .read(youActionsProvider)
        .setThemeMode(ThemeMode.light);
    await patchSent.future;
    container
        .read(sessionProvider.notifier)
        .updateUser(testUser({'email': 'bob@example.com', 'username': 'bob'}));
    gate.complete();
    await saving;

    expect(container.read(currentUserProvider)?.email, 'bob@example.com');
  });

  test('saveProfile response from the previous account is not applied to the new account', () async {
    final patchSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (!patchSent.isCompleted) patchSent.complete();
      await gate.future;
      return (200, {...meJson, 'first_name': 'Changed'});
    });
    final container = await containerWith(adapter);
    container.read(sessionProvider);

    final saving = container
        .read(youActionsProvider)
        .saveProfile(
          current: testUser(),
          draft: const ProfileDraft(
            firstName: 'Changed',
            lastName: 'Lovelace',
            username: 'ada',
            bio: 'Analyst',
            countryCode: 'GB',
            timezone: 'Europe/London',
          ),
          social: const [],
        );
    await patchSent.future;
    container
        .read(sessionProvider.notifier)
        .updateUser(
          testUser({
            'email': 'bob@example.com',
            'username': 'bob',
            'first_name': 'Bob',
          }),
        );
    gate.complete();
    await saving;

    final user = container.read(currentUserProvider);
    expect(user?.email, 'bob@example.com');
    expect(user?.firstName, 'Bob');
  });
}
