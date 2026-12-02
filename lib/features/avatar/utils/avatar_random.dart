import 'dart:math';

import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_svg.dart';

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

PixelAvatarConfig randomPixelAvatar({Random? random}) {
  final rng = random ?? Random();

  T pick<T>(List<T> options) => options[rng.nextInt(options.length)];

  final background = pick(const [
    BackgroundPattern.emerald,
    BackgroundPattern.ocean,
    BackgroundPattern.sunset,
    BackgroundPattern.dark,
  ]);
  final expression = pick(_curatedExpressions);
  final backgroundPalette =
      backgroundPalettes[background.name] ?? backgroundPalettes['emerald']!;

  return PixelAvatarConfig(
    skinTone: pick(const [
      SkinTone.peach,
      SkinTone.tan,
      SkinTone.warmBrown,
      SkinTone.deepBronze,
    ]),
    headShape: pick(const [
      HeadShape.classic,
      HeadShape.classic,
      HeadShape.round,
    ]),
    hairStyle: pick(const [
      HairStyle.trainer,
      HairStyle.spiky,
      HairStyle.curly,
      HairStyle.sidePart,
    ]),
    hairColor: pick(const [
      HairColor.black,
      HairColor.brown,
      HairColor.golden,
      HairColor.fireRed,
      HairColor.silver,
    ]),
    eyes: expression.eyes,
    eyeColor: pick(const [
      EyeColor.dark,
      EyeColor.oceanBlue,
      EyeColor.emerald,
      EyeColor.amber,
    ]),
    eyebrows: expression.eyebrows,
    mouth: expression.mouth,
    facialHair: pick(const [
      FacialHair.none,
      FacialHair.none,
      FacialHair.shaved,
      FacialHair.mustache,
      FacialHair.lightBeard,
      FacialHair.beard,
    ]),
    headwear: pick(const [
      Headwear.none,
      Headwear.none,
      Headwear.trainerCap,
      Headwear.headphones,
      Headwear.beanie,
    ]),
    headwearColor: pick(const [
      HeadwearColor.red,
      HeadwearColor.blue,
      HeadwearColor.black,
      HeadwearColor.white,
      HeadwearColor.gold,
    ]),
    glasses: pick(const [
      Glasses.none,
      Glasses.none,
      Glasses.pixelShades,
      Glasses.vrVisor,
    ]),
    glassesColor: pick(const [
      GlassesColor.black,
      GlassesColor.neon,
      GlassesColor.gold,
    ]),
    accessory: pick(const [
      FaceAccessory.none,
      FaceAccessory.none,
      FaceAccessory.blush,
      FaceAccessory.earring,
    ]),
    shirtColor: pick(const [
      ShirtColor.navy,
      ShirtColor.crimson,
      ShirtColor.charcoal,
      ShirtColor.emerald,
      ShirtColor.amber,
      ShirtColor.white,
    ]),
    background: background,
    bgColor: avatarHex(backgroundPalette.base),
    aura: pick(const [
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.sparkles,
    ]),
  );
}
