import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/providers/avatar_providers.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/fake_session.dart';
import '../../../support/test_app.dart';
import '../../you/you_test_support.dart';

Map<String, dynamic> _avatar(int version) => {
  'loadout': {'skinTone': 'tan'},
  'svg_data': 'svg-$version',
  'version': version,
};

void main() {
  test(
    'avatar save from the previous account cannot overwrite the new account',
    () async {
      var fetchedVersion = 3;
      final putSent = Completer<void>();
      final gate = Completer<void>();
      final adapter = FakeResponderAdapter((options) async {
        if (options.method == 'PUT') {
          if (!putSent.isCompleted) putSent.complete();
          await gate.future;
          return (200, _avatar(4));
        }
        if (options.path == '/avatars/me') {
          return (200, _avatar(fetchedVersion));
        }
        return (
          200,
          {'items': [], 'total': 0, 'page': 1, 'size': 20, 'pages': 1},
        );
      });
      final container = ProviderContainer(
        overrides: [
          ...await testOverrides(adapter: adapter),
          sessionProvider.overrideWith(
            () => FakeSession(SessionState.signedIn(testUser())),
          ),
        ],
      );
      addTearDown(container.dispose);
      await container.read(avatarMeProvider.future);

      final saving = container
          .read(avatarMeProvider.notifier)
          .save(loadout: const PixelAvatarConfig(), svgData: 'svg-4');
      await putSent.future;
      fetchedVersion = 9;
      container
          .read(sessionProvider.notifier)
          .updateUser(
            testUser({'email': 'bob@example.com', 'username': 'bob'}),
          );
      await container.read(avatarMeProvider.future);
      gate.complete();
      await saving;

      expect(container.read(avatarMeProvider).requireValue.version, 9);
    },
  );
}
