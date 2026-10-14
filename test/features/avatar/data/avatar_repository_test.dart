import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_repository.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

import '../../../support/fake_responder_adapter.dart';

const _manifestBody = {
  'items_by_slot': {
    'hairStyle': [
      {
        'slug': 'trainer',
        'slot': 'hairStyle',
        'name': 'Classic',
        'tier': 'FREE',
        'required_value': 0,
        'color_channel': null,
        'is_unlocked': true,
      },
      {
        'slug': 'spiky',
        'slot': 'hairStyle',
        'name': 'Spiky',
        'tier': 'LEVEL',
        'required_value': 5,
        'color_channel': null,
        'is_unlocked': false,
      },
    ],
  },
};

void main() {
  group('AvatarRepository', () {
    test('fetchManifest parses items grouped by slot', () async {
      final adapter = FakeResponderAdapter((_) => (200, _manifestBody));
      final repo = AvatarRepository(buildFakeDio(adapter));

      final manifest = await repo.fetchManifest();

      expect(adapter.requests.single.method, 'GET');
      expect(adapter.requests.single.path, '/avatars/manifest');
      final hair = manifest.itemsBySlot['hairStyle']!;
      expect(hair.map((i) => i.slug), ['trainer', 'spiky']);
      expect(hair[0].isUnlocked, isTrue);
      expect(hair[1].isUnlocked, isFalse);
      expect(hair[1].requiredValue, 5);
    });

    test('fetchMe parses loadout, svg data and version', () async {
      final adapter = FakeResponderAdapter(
        (_) => (
          200,
          {
            'loadout': {'skinTone': 'tan', 'hairStyle': 'trainer'},
            'svg_data': 'data:image/svg+xml;utf8,%3Csvg%3E%3C%2Fsvg%3E',
            'version': 3,
          },
        ),
      );
      final repo = AvatarRepository(buildFakeDio(adapter));

      final me = await repo.fetchMe();

      expect(adapter.requests.single.path, '/avatars/me');
      expect(me.loadout, {'skinTone': 'tan', 'hairStyle': 'trainer'});
      expect(me.svgData, 'data:image/svg+xml;utf8,%3Csvg%3E%3C%2Fsvg%3E');
      expect(me.version, 3);
    });

    test('saveMe puts the loadout and svg data to /avatars/me', () async {
      final adapter = FakeResponderAdapter(
        (_) => (200, {'loadout': {}, 'svg_data': 'x', 'version': 4}),
      );
      final repo = AvatarRepository(buildFakeDio(adapter));
      const config = PixelAvatarConfig(hairStyle: HairStyle.spiky);

      final saved = await repo.saveMe(loadout: config, svgData: 'x');

      final req = adapter.requests.single;
      expect(req.method, 'PUT');
      expect(req.path, '/avatars/me');
      expect(req.data, {'loadout': config.toJson(), 'svg_data': 'x'});
      expect(saved.version, 4);
    });
  });
}
