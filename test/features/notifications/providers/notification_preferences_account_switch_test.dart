import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/api/dio_provider.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';

import '../../../support/account_switch.dart';
import '../../../support/fake_responder_adapter.dart';

void main() {
  test('preference save from the previous account cannot overwrite the new account', () async {
    var socialAlerts = false;
    final patchSent = Completer<void>();
    final gate = Completer<void>();
    final adapter = FakeResponderAdapter((options) async {
      if (options.method == 'PATCH') {
        patchSent.complete();
        await gate.future;
        return (200, {'social_alerts': true, 'streak_reminders': false});
      }
      return (200, {'social_alerts': socialAlerts, 'streak_reminders': false});
    });
    final container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(buildFakeDio(adapter)),
        switchableUsername,
      ],
    );
    addTearDown(container.dispose);
    await container.read(notificationPreferencesProvider.future);

    final saving = container
        .read(notificationPreferencesProvider.notifier)
        .setSocialAlerts(true);
    await patchSent.future;
    socialAlerts = false;
    switchAccount(container, 'bob');
    await container.read(notificationPreferencesProvider.future);
    gate.complete();
    await saving;

    expect(
      container.read(notificationPreferencesProvider).value!.socialAlerts,
      isFalse,
    );
  });
}
