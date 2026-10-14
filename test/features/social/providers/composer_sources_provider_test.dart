import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/social/providers/composer_sources_provider.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../../you/you_test_support.dart';

void main() {
  test('composerHabitLogsProvider surfaces a failed log fetch', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/habits/logs') return (500, {'detail': 'nope'});
      return (200, <Object>[]);
    });
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        ...await testOverrides(adapter: adapter),
        sessionProvider.overrideWith(
          () => FakeSession(SessionState.signedIn(testUser())),
        ),
      ],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(composerHabitLogsProvider, (_, _) {});
    addTearDown(subscription.close);

    await expectLater(
      container.read(composerHabitLogsProvider.future),
      throwsA(isA<DioException>()),
    );
  });
}
