import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_studio_options.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_color.dart';
import 'package:upfler_mobile/features/avatar/utils/avatar_shapes.dart';

PixelAvatarConfig deterministicAvatarConfig(String seed) {
  final trimmed = seed.toLowerCase().trim();
  final normalized = trimmed.isEmpty ? 'upfler' : trimmed;
  final hash = _hashSeed(normalized);
  final feminine = ((_hashSeed('feminine:$normalized') >> 6) & 1) == 1;

  T pick<T>(List<T> options, int shift) =>
      options[(hash >> shift) % options.length];

  final background = pick([
    BackgroundPattern.emerald,
    BackgroundPattern.ocean,
    BackgroundPattern.sunset,
    BackgroundPattern.dark,
    BackgroundPattern.slate,
  ], 24);
  final backgroundPalette =
      backgroundPalettes[background.name] ?? backgroundPalettes['emerald']!;
  final expression = pick(
    feminine ? feminineExpressionOptions : curatedExpressionOptions,
    7,
  );

  return PixelAvatarConfig(
    skinTone: pick([
      SkinTone.peach,
      SkinTone.light,
      SkinTone.tan,
      SkinTone.warmBrown,
      SkinTone.deepBronze,
    ], 0),
    headShape: pick([HeadShape.classic, HeadShape.classic, HeadShape.round], 1),
    hairStyle: pick(
      feminine
          ? feminineHairStyles
          : [
              HairStyle.trainer,
              HairStyle.spiky,
              HairStyle.curly,
              HairStyle.sidePart,
            ],
      3,
    ),
    hairColor: pick([
      HairColor.black,
      HairColor.brown,
      HairColor.golden,
      HairColor.fireRed,
      HairColor.silver,
    ], 5),
    eyes: expression.eyes,
    eyeColor: pick([
      EyeColor.dark,
      EyeColor.darkBrown,
      EyeColor.oceanBlue,
      EyeColor.emerald,
      EyeColor.amber,
    ], 9),
    eyebrows: expression.eyebrows,
    mouth: expression.mouth,
    facialHair: feminine
        ? FacialHair.none
        : pick([
            FacialHair.none,
            FacialHair.none,
            FacialHair.shaved,
            FacialHair.stubble,
            FacialHair.mustache,
            FacialHair.lightBeard,
            FacialHair.beard,
          ], 12),
    headwear: pick(
      feminine
          ? feminineHeadwears
          : [
              Headwear.none,
              Headwear.none,
              Headwear.trainerCap,
              Headwear.headphones,
              Headwear.beanie,
            ],
      14,
    ),
    headwearColor: pick([
      HeadwearColor.red,
      HeadwearColor.blue,
      HeadwearColor.black,
      HeadwearColor.white,
      HeadwearColor.gold,
    ], 16),
    glasses: pick(
      feminine
          ? feminineGlasses
          : [Glasses.none, Glasses.none, Glasses.pixelShades, Glasses.vrVisor],
      18,
    ),
    glassesColor: pick([
      GlassesColor.black,
      GlassesColor.neon,
      GlassesColor.gold,
      GlassesColor.silver,
    ], 20),
    accessory: pick([
      FaceAccessory.none,
      FaceAccessory.none,
      FaceAccessory.blush,
      FaceAccessory.earring,
    ], 22),
    shirtColor: pick([
      ShirtColor.navy,
      ShirtColor.crimson,
      ShirtColor.charcoal,
      ShirtColor.emerald,
      ShirtColor.amber,
      ShirtColor.white,
    ], 26),
    background: background,
    bgColor: avatarHex(backgroundPalette.base),
    aura: pick([
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.none,
      AuraEffect.sparkles,
    ], 27),
  );
}

int _hashSeed(String seed) {
  var hash = 5381;
  for (final unit in seed.codeUnits) {
    hash = (hash * 33).toSigned(32) ^ unit;
  }
  return hash.abs();
}
