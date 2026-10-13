import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/avatar_manifest.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_lock.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_random.dart';

AvatarAsset _asset(
  String slug, {
  required String tier,
  int requiredValue = 0,
  bool unlocked = true,
  String slot = 'hairStyle',
}) {
  return AvatarAsset(
    slug: slug,
    slot: slot,
    name: slug,
    tier: tier,
    requiredValue: requiredValue,
    isUnlocked: unlocked,
  );
}

final _manifest = AvatarManifest(
  itemsBySlot: {
    'hairStyle': [
      _asset('trainer', tier: 'FREE'),
      _asset('spiky', tier: 'LEVEL', requiredValue: 5, unlocked: false),
      _asset('curly', tier: 'STREAK', requiredValue: 7, unlocked: false),
      _asset('messy', tier: 'PREMIUM', unlocked: false),
      _asset('buzz', tier: 'CARD', unlocked: false),
    ],
  },
);

void main() {
  group('avatarLockFor', () {
    test('unlocked and unknown items are never locked', () {
      expect(
        avatarLockFor(
          manifest: _manifest,
          slot: 'hairStyle',
          slug: 'trainer',
        ).isUnlocked,
        isTrue,
      );
      expect(
        avatarLockFor(
          manifest: null,
          slot: 'hairStyle',
          slug: 'spiky',
        ).isUnlocked,
        isTrue,
      );
    });

    test('explains level, streak and staff locks', () {
      final level = avatarLockFor(
        manifest: _manifest,
        slot: 'hairStyle',
        slug: 'spiky',
      );
      expect(level.isUnlocked, isFalse);
      expect(level.badge, 'Lvl 5');
      expect(level.description, 'Unlocks when you reach Level 5.');

      final streak = avatarLockFor(
        manifest: _manifest,
        slot: 'hairStyle',
        slug: 'curly',
      );
      expect(streak.badge, '7d');
      expect(streak.description, 'Unlocks with a 7-day habit streak.');

      final premium = avatarLockFor(
        manifest: _manifest,
        slot: 'hairStyle',
        slug: 'messy',
      );
      expect(premium.badge, 'Staff');
      expect(premium.description, 'Reserved for staff accounts.');
    });

    test('card locks show collected progress against the card requirement', () {
      final lock = avatarLockFor(
        manifest: _manifest,
        slot: 'hairStyle',
        slug: 'buzz',
        cards: (
          collected: {'hairStyle:buzz': 2},
          required: {'hairStyle:buzz': 4},
        ),
      );

      expect(lock.badge, '2/4');
      expect(
        lock.description,
        'Collect 4 cards from Treasure Chests to unlock (2/4 collected).',
      );
    });

    test(
      'card locks fall back to the default requirement without progress',
      () {
        final lock = avatarLockFor(
          manifest: _manifest,
          slot: 'hairStyle',
          slug: 'buzz',
        );

        expect(lock.badge, '0/$avatarCardsPerUnlock');
      },
    );
  });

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
    test('never picks a locked item from the manifest', () {
      bool isUnlocked(String slot, String slug) =>
          avatarLockFor(manifest: _manifest, slot: slot, slug: slug).isUnlocked;

      for (var seed = 0; seed < 40; seed++) {
        final config = randomPixelAvatar(
          isUnlocked: isUnlocked,
          random: Random(seed),
        );

        expect(isUnlocked('hairStyle', config.hairStyle.name), isTrue);
        expect(isUnlocked('eyes', config.eyes.name), isTrue);
      }
    });
  });
}
