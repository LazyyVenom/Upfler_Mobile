import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/providers/notification_preferences_provider.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';

import '../../../support/test_app.dart';
import '../../you/you_test_support.dart';

void main() {
  Future<ProviderContainer> containerFor(FakeResponderAdapter adapter) async {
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

  test(
    'setSocialAlerts updates optimistically and keeps the saved value',
    () async {
      final adapter = FakeResponderAdapter((options) {
        if (options.method == 'PATCH') {
          return (200, {'social_alerts': true, 'streak_reminders': true});
        }
        return (200, {'social_alerts': false, 'streak_reminders': true});
      });
      final container = await containerFor(adapter);
      await container.read(notificationPreferencesProvider.future);

      await container
          .read(notificationPreferencesProvider.notifier)
          .setSocialAlerts(true);

      expect(
        container.read(notificationPreferencesProvider).value!.socialAlerts,
        isTrue,
      );
      expect(adapter.requests.last.data, {'social_alerts': true});
    },
  );

  test('setSocialAlerts rolls back when the request fails', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (500, {'detail': 'boom'});
      }
      return (200, {'social_alerts': false, 'streak_reminders': true});
    });
    final container = await containerFor(adapter);
    await container.read(notificationPreferencesProvider.future);

    await container
        .read(notificationPreferencesProvider.notifier)
        .setSocialAlerts(true);

    expect(
      container.read(notificationPreferencesProvider).value!.socialAlerts,
      isFalse,
    );
  });
}
