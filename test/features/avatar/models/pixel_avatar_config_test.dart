import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

void main() {
  test('parses a saved loadout with every field', () {
    final config = PixelAvatarConfig.fromJson({
      'skinTone': 'warmBrown',
      'headShape': 'square',
      'hairStyle': 'sidePart',
      'hairColor': 'fireRed',
      'eyes': 'wink',
      'eyeColor': 'crimson',
      'eyebrows': 'raised',
      'mouth': 'grin',
      'facialHair': 'lightBeard',
      'headwear': 'headphones',
      'headwearColor': 'gold',
      'glasses': 'retroRound',
      'glassesColor': 'neon',
      'accessory': 'earring',
      'shirtColor': 'teal',
      'background': 'purple',
      'bgColor': '#581c87',
      'aura': 'sparkles',
      'displayMode': 'framed',
    });

    expect(config.skinTone, SkinTone.warmBrown);
    expect(config.headShape, HeadShape.square);
    expect(config.hairStyle, HairStyle.sidePart);
    expect(config.hairColor, HairColor.fireRed);
    expect(config.eyes, EyeExpression.wink);
    expect(config.eyeColor, EyeColor.crimson);
    expect(config.eyebrows, EyebrowStyle.raised);
    expect(config.mouth, MouthExpression.grin);
    expect(config.facialHair, FacialHair.lightBeard);
    expect(config.headwear, Headwear.headphones);
    expect(config.headwearColor, HeadwearColor.gold);
    expect(config.glasses, Glasses.retroRound);
    expect(config.glassesColor, GlassesColor.neon);
    expect(config.accessory, FaceAccessory.earring);
    expect(config.shirtColor, ShirtColor.teal);
    expect(config.background, BackgroundPattern.purple);
    expect(config.bgColor, '#581c87');
    expect(config.aura, AuraEffect.sparkles);
  });

  test('round trips through json with website key names', () {
    const config = PixelAvatarConfig(
      skinTone: SkinTone.tan,
      hairStyle: HairStyle.buzz,
      background: BackgroundPattern.ocean,
      bgColor: '#075985',
    );
    final json = config.toJson();
    expect(json['skinTone'], 'tan');
    expect(json['hairStyle'], 'buzz');
    expect(json['background'], 'ocean');
    expect(json['bgColor'], '#075985');
    expect(PixelAvatarConfig.fromJson(json), config);
  });

  test('feminine slugs round trip through json', () {
    final config = PixelAvatarConfig.fromJson({
      'hairStyle': 'braids',
      'eyes': 'lashes',
      'mouth': 'lipstick',
      'headwear': 'flowerClip',
      'headwearColor': 'gold',
    });
    expect(config.hairStyle, HairStyle.braids);
    expect(config.eyes, EyeExpression.lashes);
    expect(config.mouth, MouthExpression.lipstick);
    expect(config.headwear, Headwear.flowerClip);
    final json = config.toJson();
    expect(json['hairStyle'], 'braids');
    expect(json['eyes'], 'lashes');
    expect(json['mouth'], 'lipstick');
    expect(json['headwear'], 'flowerClip');
    for (final style in ['long', 'wavy', 'ponytail', 'bun', 'bob', 'braids']) {
      expect(
        PixelAvatarConfig.fromJson({'hairStyle': style}).toJson()['hairStyle'],
        style,
      );
    }
    expect(
      PixelAvatarConfig.fromJson({'headwear': 'bow'}).headwear,
      Headwear.bow,
    );
    expect(PixelAvatarConfig.fromJson(json), config);
  });

  test('missing and null values fall back to the website defaults', () {
    final config = PixelAvatarConfig.fromJson({
      'skinTone': null,
      'glasses': 'none',
    });
    expect(config.skinTone, SkinTone.peach);
    expect(config.glasses, Glasses.none);
    expect(config.hairStyle, HairStyle.trainer);
    expect(config.shirtColor, ShirtColor.navy);
    expect(config.bgColor, isNull);
  });

  test('unknown enum values fall back to the website defaults', () {
    final config = PixelAvatarConfig.fromJson({
      'skinTone': 'neon',
      'hairStyle': 'mohawk',
      'background': 'rainbow',
    });
    expect(config.skinTone, SkinTone.peach);
    expect(config.hairStyle, HairStyle.trainer);
    expect(config.background, BackgroundPattern.none);
  });
}
