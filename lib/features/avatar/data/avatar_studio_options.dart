import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

final class AvatarOption<T extends Enum> {
  const AvatarOption(this.value, this.label);

  final T value;
  final String label;
}

enum AvatarStudioTab { face, expression, hair, headwear, outfit, backdrop }

const avatarStudioTabLabels = <AvatarStudioTab, String>{
  AvatarStudioTab.face: 'Face',
  AvatarStudioTab.expression: 'Expression',
  AvatarStudioTab.hair: 'Hair',
  AvatarStudioTab.headwear: 'Hats',
  AvatarStudioTab.outfit: 'Outfit',
  AvatarStudioTab.backdrop: 'Backdrop',
};

const skinToneOptions = <AvatarOption<SkinTone>>[
  AvatarOption(SkinTone.peach, 'Fair Peach'),
  AvatarOption(SkinTone.light, 'Light'),
  AvatarOption(SkinTone.tan, 'Golden Tan'),
  AvatarOption(SkinTone.warmBrown, 'Warm Caramel'),
  AvatarOption(SkinTone.deepBronze, 'Deep Bronze'),
];

const headShapeOptions = <AvatarOption<HeadShape>>[
  AvatarOption(HeadShape.classic, 'Classic'),
  AvatarOption(HeadShape.round, 'Round'),
  AvatarOption(HeadShape.square, 'Square'),
];

const facialHairOptions = <AvatarOption<FacialHair>>[
  AvatarOption(FacialHair.none, 'Clean'),
  AvatarOption(FacialHair.shaved, 'Shaved'),
  AvatarOption(FacialHair.stubble, 'Stubble'),
  AvatarOption(FacialHair.mustache, 'Mustache'),
  AvatarOption(FacialHair.lightBeard, 'Light Beard'),
  AvatarOption(FacialHair.beard, 'Full Beard'),
];

const accessoryOptions = <AvatarOption<FaceAccessory>>[
  AvatarOption(FaceAccessory.none, 'None'),
  AvatarOption(FaceAccessory.blush, 'Blush'),
  AvatarOption(FaceAccessory.earring, 'Earring'),
];

const eyeColorOptions = <AvatarOption<EyeColor>>[
  AvatarOption(EyeColor.dark, 'Charcoal'),
  AvatarOption(EyeColor.darkBrown, 'Dark Brown'),
  AvatarOption(EyeColor.oceanBlue, 'Ocean Blue'),
  AvatarOption(EyeColor.amber, 'Amber Gold'),
  AvatarOption(EyeColor.emerald, 'Emerald'),
  AvatarOption(EyeColor.crimson, 'Ruby Crimson'),
];

const hairStyleOptions = <AvatarOption<HairStyle>>[
  AvatarOption(HairStyle.trainer, 'Classic'),
  AvatarOption(HairStyle.spiky, 'Spiky'),
  AvatarOption(HairStyle.curly, 'Curls'),
  AvatarOption(HairStyle.sidePart, 'Side Part'),
  AvatarOption(HairStyle.messy, 'Tousled'),
  AvatarOption(HairStyle.buzz, 'Buzz'),
  AvatarOption(HairStyle.long, 'Long'),
  AvatarOption(HairStyle.wavy, 'Waves'),
  AvatarOption(HairStyle.ponytail, 'Ponytail'),
  AvatarOption(HairStyle.bun, 'Top Bun'),
  AvatarOption(HairStyle.bob, 'Bob'),
  AvatarOption(HairStyle.braids, 'Braids'),
];

const hairColorOptions = <AvatarOption<HairColor>>[
  AvatarOption(HairColor.black, 'Obsidian Black'),
  AvatarOption(HairColor.brown, 'Classic Brown'),
  AvatarOption(HairColor.golden, 'Electric Gold'),
  AvatarOption(HairColor.fireRed, 'Crimson Fire'),
  AvatarOption(HairColor.emerald, 'Emerald Green'),
  AvatarOption(HairColor.silver, 'Silver Platinum'),
];

const headwearOptions = <AvatarOption<Headwear>>[
  AvatarOption(Headwear.none, 'None'),
  AvatarOption(Headwear.trainerCap, 'Cap'),
  AvatarOption(Headwear.headphones, 'Headset'),
  AvatarOption(Headwear.beanie, 'Beanie'),
  AvatarOption(Headwear.bandana, 'Bandana'),
  AvatarOption(Headwear.bow, 'Bow'),
  AvatarOption(Headwear.flowerClip, 'Flower'),
];

const headwearColorOptions = <AvatarOption<HeadwearColor>>[
  AvatarOption(HeadwearColor.red, 'Crimson Red'),
  AvatarOption(HeadwearColor.blue, 'Cerulean Blue'),
  AvatarOption(HeadwearColor.black, 'Stealth Dark'),
  AvatarOption(HeadwearColor.white, 'Arctic White'),
  AvatarOption(HeadwearColor.gold, 'Champion Gold'),
];

const glassesOptions = <AvatarOption<Glasses>>[
  AvatarOption(Glasses.none, 'None'),
  AvatarOption(Glasses.pixelShades, 'Shades'),
  AvatarOption(Glasses.retroRound, 'Round'),
  AvatarOption(Glasses.vrVisor, 'Visor'),
];

const glassesColorOptions = <AvatarOption<GlassesColor>>[
  AvatarOption(GlassesColor.black, 'Midnight Dark'),
  AvatarOption(GlassesColor.silver, 'Retro Silver'),
  AvatarOption(GlassesColor.gold, 'Vintage Gold'),
  AvatarOption(GlassesColor.neon, 'Cyber Neon'),
];

const shirtColorOptions = <AvatarOption<ShirtColor>>[
  AvatarOption(ShirtColor.navy, 'Royal Navy'),
  AvatarOption(ShirtColor.crimson, 'Crimson Red'),
  AvatarOption(ShirtColor.charcoal, 'Charcoal Black'),
  AvatarOption(ShirtColor.emerald, 'Emerald Green'),
  AvatarOption(ShirtColor.amber, 'Amber Gold'),
  AvatarOption(ShirtColor.white, 'Crisp White'),
  AvatarOption(ShirtColor.purple, 'Royal Purple'),
  AvatarOption(ShirtColor.teal, 'Deep Teal'),
];

const backgroundOptions = <AvatarOption<BackgroundPattern>>[
  AvatarOption(BackgroundPattern.ocean, 'Ocean'),
  AvatarOption(BackgroundPattern.emerald, 'Emerald'),
  AvatarOption(BackgroundPattern.sunset, 'Sunset'),
  AvatarOption(BackgroundPattern.purple, 'Purple'),
  AvatarOption(BackgroundPattern.dark, 'Midnight'),
  AvatarOption(BackgroundPattern.slate, 'Slate'),
  AvatarOption(BackgroundPattern.none, 'None'),
];

const auraOptions = <AvatarOption<AuraEffect>>[
  AvatarOption(AuraEffect.none, 'None'),
  AvatarOption(AuraEffect.sparkles, 'Sparkles'),
];

final class AvatarExpressionOption {
  const AvatarExpressionOption({
    required this.id,
    required this.label,
    required this.eyes,
    required this.eyebrows,
    required this.mouth,
  });

  final String id;
  final String label;
  final EyeExpression eyes;
  final EyebrowStyle eyebrows;
  final MouthExpression mouth;
}

const curatedExpressionOptions = <AvatarExpressionOption>[
  AvatarExpressionOption(
    id: 'confident',
    label: 'Confident',
    eyes: EyeExpression.trainer,
    eyebrows: EyebrowStyle.neutral,
    mouth: MouthExpression.smile,
  ),
  AvatarExpressionOption(
    id: 'joyful',
    label: 'Joyful',
    eyes: EyeExpression.happy,
    eyebrows: EyebrowStyle.soft,
    mouth: MouthExpression.grin,
  ),
  AvatarExpressionOption(
    id: 'chill',
    label: 'Chill',
    eyes: EyeExpression.cool,
    eyebrows: EyebrowStyle.soft,
    mouth: MouthExpression.smile,
  ),
  AvatarExpressionOption(
    id: 'focused',
    label: 'Focused',
    eyes: EyeExpression.focused,
    eyebrows: EyebrowStyle.intense,
    mouth: MouthExpression.neutral,
  ),
  AvatarExpressionOption(
    id: 'playful',
    label: 'Playful',
    eyes: EyeExpression.wink,
    eyebrows: EyebrowStyle.soft,
    mouth: MouthExpression.smirk,
  ),
];

const lashExpressionOptions = <AvatarExpressionOption>[
  AvatarExpressionOption(
    id: 'sweet',
    label: 'Sweet',
    eyes: EyeExpression.lashes,
    eyebrows: EyebrowStyle.soft,
    mouth: MouthExpression.smile,
  ),
  AvatarExpressionOption(
    id: 'glam',
    label: 'Glam',
    eyes: EyeExpression.lashes,
    eyebrows: EyebrowStyle.neutral,
    mouth: MouthExpression.lipstick,
  ),
  AvatarExpressionOption(
    id: 'radiant',
    label: 'Radiant',
    eyes: EyeExpression.happy,
    eyebrows: EyebrowStyle.soft,
    mouth: MouthExpression.lipstick,
  ),
];

const avatarExpressionOptions = <AvatarExpressionOption>[
  ...curatedExpressionOptions,
  ...lashExpressionOptions,
];

final feminineExpressionOptions = <AvatarExpressionOption>[
  ...lashExpressionOptions,
  ...lashExpressionOptions,
  for (final option in curatedExpressionOptions)
    if (const {'confident', 'joyful', 'chill'}.contains(option.id)) option,
];

const feminineHeadwears = <Headwear>[
  Headwear.none,
  Headwear.none,
  Headwear.none,
  Headwear.bow,
  Headwear.flowerClip,
  Headwear.headphones,
  Headwear.beanie,
];

const feminineGlasses = <Glasses>[
  Glasses.none,
  Glasses.none,
  Glasses.none,
  Glasses.none,
  Glasses.none,
  Glasses.retroRound,
  Glasses.pixelShades,
];
