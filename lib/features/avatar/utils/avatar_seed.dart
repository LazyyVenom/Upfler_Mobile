import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

const _defaults = PixelAvatarConfig();

typedef _CuratedExpression = ({
  EyeExpression eyes,
  EyebrowStyle eyebrows,
  MouthExpression mouth,
});

const _curatedExpressions = <_CuratedExpression>[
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

PixelAvatarConfig deterministicAvatarConfig(String seed) {
  final normalized = seed.toLowerCase().trim();
  final hash = _hashSeed(normalized.isEmpty ? 'upfler' : normalized);

  T pick<T extends Enum>(String slot, List<T> options, int shift, T fallback) {
    final allowed = [
      for (final value in options)
        if (_isFree(slot, value.name)) value,
    ];
    return allowed.isEmpty
        ? fallback
        : allowed[(hash >> shift) % allowed.length];
  }

  final expressions = [
    for (final e in _curatedExpressions)
      if (_isFree('eyes', e.eyes.name) &&
          _isFree('eyebrows', e.eyebrows.name) &&
          _isFree('mouth', e.mouth.name))
        e,
  ];
  final expression = expressions.isEmpty
      ? (
          eyes: _defaults.eyes,
          eyebrows: _defaults.eyebrows,
          mouth: _defaults.mouth,
        )
      : expressions[(hash >> 7) % expressions.length];

  return PixelAvatarConfig(
    skinTone: pick(
      'skinTone',
      [
        SkinTone.peach,
        SkinTone.light,
        SkinTone.tan,
        SkinTone.warmBrown,
        SkinTone.deepBronze,
      ],
      0,
      _defaults.skinTone,
    ),
    headShape: pick(
      'headShape',
      [HeadShape.classic, HeadShape.classic, HeadShape.round],
      1,
      _defaults.headShape,
    ),
    hairStyle: pick(
      'hairStyle',
      [HairStyle.trainer, HairStyle.spiky, HairStyle.curly, HairStyle.sidePart],
      3,
      _defaults.hairStyle,
    ),
    hairColor: pick(
      'hairColor',
      [
        HairColor.black,
        HairColor.brown,
        HairColor.golden,
        HairColor.fireRed,
        HairColor.silver,
      ],
      5,
      _defaults.hairColor,
    ),
    eyes: expression.eyes,
    eyeColor: pick(
      'eyeColor',
      [
        EyeColor.dark,
        EyeColor.darkBrown,
        EyeColor.oceanBlue,
        EyeColor.emerald,
        EyeColor.amber,
      ],
      9,
      _defaults.eyeColor,
    ),
    eyebrows: expression.eyebrows,
    mouth: expression.mouth,
    facialHair: pick(
      'facialHair',
      [
        FacialHair.none,
        FacialHair.none,
        FacialHair.shaved,
        FacialHair.stubble,
        FacialHair.mustache,
        FacialHair.lightBeard,
        FacialHair.beard,
      ],
      12,
      _defaults.facialHair,
    ),
    headwear: pick(
      'headwear',
      [
        Headwear.none,
        Headwear.none,
        Headwear.trainerCap,
        Headwear.headphones,
        Headwear.beanie,
      ],
      14,
      _defaults.headwear,
    ),
    headwearColor: pick(
      'headwearColor',
      [
        HeadwearColor.red,
        HeadwearColor.blue,
        HeadwearColor.black,
        HeadwearColor.white,
        HeadwearColor.gold,
      ],
      16,
      _defaults.headwearColor,
    ),
    glasses: pick(
      'glasses',
      [Glasses.none, Glasses.none, Glasses.pixelShades, Glasses.vrVisor],
      18,
      _defaults.glasses,
    ),
    glassesColor: pick(
      'glassesColor',
      [
        GlassesColor.black,
        GlassesColor.neon,
        GlassesColor.gold,
        GlassesColor.silver,
      ],
      20,
      _defaults.glassesColor,
    ),
    accessory: pick(
      'accessory',
      [
        FaceAccessory.none,
        FaceAccessory.none,
        FaceAccessory.blush,
        FaceAccessory.earring,
      ],
      22,
      _defaults.accessory,
    ),
    shirtColor: pick(
      'shirtColor',
      [
        ShirtColor.navy,
        ShirtColor.crimson,
        ShirtColor.charcoal,
        ShirtColor.emerald,
        ShirtColor.amber,
        ShirtColor.white,
      ],
      26,
      _defaults.shirtColor,
    ),
    background: pick(
      'background',
      [
        BackgroundPattern.emerald,
        BackgroundPattern.ocean,
        BackgroundPattern.sunset,
        BackgroundPattern.dark,
        BackgroundPattern.slate,
      ],
      24,
      _defaults.background,
    ),
    aura: pick(
      'aura',
      [AuraEffect.none, AuraEffect.none, AuraEffect.none, AuraEffect.sparkles],
      27,
      _defaults.aura,
    ),
  );
}

bool _isFree(String slot, String value) {
  final free = avatarFreeItems[slot];
  return free == null || free.contains(value);
}

int _hashSeed(String seed) {
  var hash = 5381;
  for (final unit in seed.codeUnits) {
    hash = (hash * 33).toSigned(32) ^ unit;
  }
  return hash.abs();
}
