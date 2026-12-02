import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_options.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_random.dart';

AvatarAsset _asset(String slug) {
  return AvatarAsset(slug: slug, slot: 'hairStyle', name: slug);
}

final _manifest = AvatarManifest(
  itemsBySlot: {
    'hairStyle': [
      _asset('trainer'),
      _asset('spiky'),
      _asset('curly'),
      _asset('messy'),
      _asset('buzz'),
    ],
  },
);

void main() {
  group('avatarOptionsFor', () {
    test('keeps only manifest items plus the current value', () {
      final options = avatarOptionsFor<HairStyle>(
        manifest: _manifest,
        slot: 'hairStyle',
        all: hairStyleOptions,
        current: HairStyle.trainer,
      );

      expect(options.map((o) => o.value), [
        HairStyle.trainer,
        HairStyle.spiky,
        HairStyle.curly,
        HairStyle.messy,
        HairStyle.buzz,
      ]);
    });

    test(
      'returns every option when the manifest has no entries for the slot',
      () {
        final options = avatarOptionsFor<HairStyle>(
          manifest: _manifest,
          slot: 'aura',
          all: hairStyleOptions,
          current: HairStyle.trainer,
        );

        expect(options.length, hairStyleOptions.length);
      },
    );
  });

  group('randomPixelAvatar', () {
    test('is deterministic for a seeded random source', () {
      expect(
        randomPixelAvatar(random: Random(7)),
        randomPixelAvatar(random: Random(7)),
      );
    });

    test('picks across the full option pool', () {
      final hairStyles = {
        for (var seed = 0; seed < 60; seed++)
          randomPixelAvatar(random: Random(seed)).hairStyle,
      };
      expect(hairStyles, {
        HairStyle.trainer,
        HairStyle.spiky,
        HairStyle.curly,
        HairStyle.sidePart,
      });
    });
  });
}
