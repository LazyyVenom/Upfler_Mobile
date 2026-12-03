import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../../you/you_test_support.dart';

const _avatar = {
  'loadout': {'skinTone': 'tan'},
  'svg_data': 'svg',
  'version': 1,
};

Future<ProviderContainer> _container(
  FakeResponderAdapter adapter,
  FakeAnalytics analytics,
) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(adapter: adapter),
      analyticsProvider.overrideWithValue(analytics),
      sessionProvider.overrideWith(
        () => FakeSession(SessionState.signedIn(testUser())),
      ),
    ],
  );
  addTearDown(container.dispose);
  await container.read(avatarMeProvider.future);
  return container;
}

void main() {
  test('save tracks avatar_saved once after the API succeeds', () async {
    final analytics = FakeAnalytics();
    final container = await _container(
      FakeResponderAdapter((options) => (200, _avatar)),
      analytics,
    );

    await container
        .read(avatarMeProvider.notifier)
        .save(loadout: const PixelAvatarConfig(), svgData: 'svg');

    expect(analytics.events.single.name, 'avatar_saved');
    expect(analytics.events.single.properties, isEmpty);
  });

  test('a failed save tracks nothing', () async {
    final analytics = FakeAnalytics();
    final container = await _container(
      FakeResponderAdapter(
        (options) => options.method == 'PUT'
            ? (500, {'detail': 'boom'})
            : (200, _avatar),
      ),
      analytics,
    );

    await expectLater(
      container
          .read(avatarMeProvider.notifier)
          .save(loadout: const PixelAvatarConfig(), svgData: 'svg'),
      throwsA(anything),
    );

    expect(analytics.events, isEmpty);
  });
}
