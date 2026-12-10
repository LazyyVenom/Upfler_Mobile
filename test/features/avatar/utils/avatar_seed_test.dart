import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_seed.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';

const _websiteSeeds = [
  (
    seed: 'ada',
    config: {
      'skinTone': 'light',
      'headShape': 'classic',
      'hairStyle': 'braids',
      'hairColor': 'black',
      'eyes': 'happy',
      'eyeColor': 'emerald',
      'eyebrows': 'soft',
      'mouth': 'lipstick',
      'facialHair': 'none',
      'headwear': 'none',
      'headwearColor': 'blue',
      'glasses': 'none',
      'glassesColor': 'black',
      'accessory': 'blush',
      'shirtColor': 'charcoal',
      'background': 'ocean',
      'bgColor': '#075985',
      'aura': 'none',
    },
  ),
  (
    seed: 'Ada Lovelace',
    config: {
      'skinTone': 'deepBronze',
      'headShape': 'round',
      'hairStyle': 'ponytail',
      'hairColor': 'silver',
      'eyes': 'lashes',
      'eyeColor': 'darkBrown',
      'eyebrows': 'soft',
      'mouth': 'smile',
      'facialHair': 'none',
      'headwear': 'flowerClip',
      'headwearColor': 'red',
      'glasses': 'retroRound',
      'glassesColor': 'neon',
      'accessory': 'earring',
      'shirtColor': 'navy',
      'background': 'sunset',
      'bgColor': '#7c2d12',
      'aura': 'none',
    },
  ),
  (
    seed: '  Upfler  ',
    config: {
      'skinTone': 'peach',
      'headShape': 'classic',
      'hairStyle': 'sidePart',
      'hairColor': 'fireRed',
      'eyes': 'wink',
      'eyeColor': 'darkBrown',
      'eyebrows': 'soft',
      'mouth': 'smirk',
      'facialHair': 'none',
      'headwear': 'trainerCap',
      'headwearColor': 'blue',
      'glasses': 'vrVisor',
      'glassesColor': 'neon',
      'accessory': 'earring',
      'shirtColor': 'charcoal',
      'background': 'slate',
      'bgColor': '#334155',
      'aura': 'none',
    },
  ),
  (
    seed: '',
    config: {
      'skinTone': 'peach',
      'headShape': 'classic',
      'hairStyle': 'sidePart',
      'hairColor': 'fireRed',
      'eyes': 'wink',
      'eyeColor': 'darkBrown',
      'eyebrows': 'soft',
      'mouth': 'smirk',
      'facialHair': 'none',
      'headwear': 'trainerCap',
      'headwearColor': 'blue',
      'glasses': 'vrVisor',
      'glassesColor': 'neon',
      'accessory': 'earring',
      'shirtColor': 'charcoal',
      'background': 'slate',
      'bgColor': '#334155',
      'aura': 'none',
    },
  ),
  (
    seed: 'zed_42',
    config: {
      'skinTone': 'peach',
      'headShape': 'round',
      'hairStyle': 'sidePart',
      'hairColor': 'black',
      'eyes': 'trainer',
      'eyeColor': 'emerald',
      'eyebrows': 'neutral',
      'mouth': 'smile',
      'facialHair': 'none',
      'headwear': 'none',
      'headwearColor': 'blue',
      'glasses': 'none',
      'glassesColor': 'silver',
      'accessory': 'blush',
      'shirtColor': 'emerald',
      'background': 'emerald',
      'bgColor': '#064e3b',
      'aura': 'none',
    },
  ),
  (
    seed: 'Anubhav',
    config: {
      'skinTone': 'light',
      'headShape': 'classic',
      'hairStyle': 'long',
      'hairColor': 'golden',
      'eyes': 'lashes',
      'eyeColor': 'darkBrown',
      'eyebrows': 'soft',
      'mouth': 'smile',
      'facialHair': 'none',
      'headwear': 'beanie',
      'headwearColor': 'black',
      'glasses': 'pixelShades',
      'glassesColor': 'gold',
      'accessory': 'earring',
      'shirtColor': 'amber',
      'background': 'slate',
      'bgColor': '#334155',
      'aura': 'none',
    },
  ),
  (
    seed: 'x',
    config: {
      'skinTone': 'deepBronze',
      'headShape': 'round',
      'hairStyle': 'bob',
      'hairColor': 'black',
      'eyes': 'lashes',
      'eyeColor': 'darkBrown',
      'eyebrows': 'neutral',
      'mouth': 'lipstick',
      'facialHair': 'none',
      'headwear': 'bow',
      'headwearColor': 'black',
      'glasses': 'none',
      'glassesColor': 'black',
      'accessory': 'none',
      'shirtColor': 'navy',
      'background': 'emerald',
      'bgColor': '#064e3b',
      'aura': 'none',
    },
  ),
];

void main() {
  for (final entry in _websiteSeeds) {
    test('seed "${entry.seed}" matches the website config', () {
      final expected = PixelAvatarConfig.fromJson(
        Map<String, dynamic>.from(entry.config),
      );
      expect(deterministicAvatarConfig(entry.seed), expected);
    });
  }

  test('feminine seeds get a feminine hairstyle and no facial hair', () {
    final ada = deterministicAvatarConfig('ada');
    expect(feminineHairStyles, contains(ada.hairStyle));
    expect(ada.facialHair, FacialHair.none);
  });

  test('seed is case and surrounding whitespace insensitive', () {
    expect(
      deterministicAvatarConfig('  ADA '),
      deterministicAvatarConfig('ada'),
    );
  });
}
