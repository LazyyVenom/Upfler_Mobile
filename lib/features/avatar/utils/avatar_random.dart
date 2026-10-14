import 'dart:math';

import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';

typedef AvatarUnlockCheck = bool Function(String slot, String slug);

const _curatedExpressions =
    <({EyeExpression eyes, EyebrowStyle eyebrows, MouthExpression mouth})>[
      (
        eyes: EyeExpression.trainer,
        eyebrows: EyebrowStyle.neutral,
        mouth: MouthExpression.smile,
      ),
      (
        eyes: EyeExpression.happy,
        eyebrows: EyebrowStyle.soft,
        mouth: MouthExpression.grin,
      ),
      (
        eyes: EyeExpression.cool,
        eyebrows: EyebrowStyle.soft,
        mouth: MouthExpression.smile,
      ),
      (
        eyes: EyeExpression.focused,
        eyebrows: EyebrowStyle.intense,
        mouth: MouthExpression.neutral,
      ),
      (
        eyes: EyeExpression.wink,
        eyebrows: EyebrowStyle.soft,
        mouth: MouthExpression.smirk,
      ),
    ];

PixelAvatarConfig randomPixelAvatar({
  required AvatarUnlockCheck isUnlocked,
  Random? random,
}) {
  final rng = random ?? Random();

  T pick<T extends Enum>(String slot, List<T> options) {
    final allowed = [
      for (final value in options)
        if (isUnlocked(slot, value.name)) value,
    ];
    return allowed.isEmpty
        ? options.first
        : allowed[rng.nextInt(allowed.length)];
  }

  final background = pick('background', const [
    BackgroundPattern.emerald,
    BackgroundPattern.ocean,
    BackgroundPattern.sunset,
    BackgroundPattern.dark,
  ]);
  final allowedExpressions = [
    for (final expression in _curatedExpressions)
      if (isUnlocked('eyes', expression.eyes.name)) expression,
  ];
  final expression = allowedExpressions.isEmpty
      ? _curatedExpressions.first
      : allowedExpressions[rng.nextInt(allowedExpressions.length)];
  final backgroundPalette =
      backgroundPalettes[background.name] ?? backgroundPalettes['emerald']!;

  return PixelAvatarConfig(
    skinTone: pick('skinTone', const [
      SkinTone.peach,
      SkinTone.tan,
      SkinTone.warmBrown,
      SkinTone.deepBronze,
    ]),
    headShape: pick('headShape', const [
      HeadShape.classic,
      HeadShape.classic,
      HeadShape.round,
    ]),
    hairStyle: pick('hairStyle', const [
      HairStyle.trainer,
      HairStyle.spiky,
      HairStyle.curly,
      HairStyle.sidePart,
    ]),
    hairColor: pick('hairColor', const [
      HairColor.black,
      HairColor.brown,
      HairColor.golden,
      HairColor.fireRed,
      HairColor.silver,
    ]),
    eyes: expression.eyes,
    eyeColor: pick('eyeColor', const [
      EyeColor.dark,
      EyeColor.oceanBlue,
      EyeColor.emerald,
      EyeColor.amber,
    ]),
    eyebrows: expression.eyebrows,
    mouth: expression.mouth,
    facialHair: pick('facialHair', const [
      FacialHair.none,
      FacialHair.none,
      FacialHair.shaved,
      FacialHair.mustache,
      FacialHair.lightBeard,
      FacialHair.beard,
    ]),
    headwear: pick('headwear', const [
      Headwear.none,
      Headwear.none,
      Headwear.trainerCap,
      Headwear.headphones,
      Headwear.beanie,
    ]),
    headwearColor: pick('headwearColor', const [
      HeadwearColor.red,
      HeadwearColor.blue,
      HeadwearColor.black,
      HeadwearColor.white,
      HeadwearColor.gold,
    ]),
    glasses: pick('glasses', const [
      Glasses.none,
      Glasses.none,
      Glasses.pixelShades,
      Glasses.vrVisor,
    ]),
    glassesColor: pick('glassesColor', const [
      GlassesColor.black,
      GlassesColor.neon,
      GlassesColor.gold,
    ]),
    accessory: pick('accessory', const [
      FaceAccessory.none,
      FaceAccessory.none,
      FaceAccessory.blush,
      FaceAccessory.earring,
    ]),
    shirtColor: pick('shirtColor', const [
      ShirtColor.navy,
      ShirtColor.crimson,
      ShirtColor.charcoal,
      ShirtColor.emerald,
      ShirtColor.amber,
      ShirtColor.white,
    ]),
    background: background,
    bgColor: avatarHex(backgroundPalette.base),
    aura: pick('aura', const [
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.sparkles,
    ]),
  );
}
