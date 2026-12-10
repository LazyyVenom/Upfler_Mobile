// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pixel_avatar_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PixelAvatarConfig _$PixelAvatarConfigFromJson(Map<String, dynamic> json) =>
    _PixelAvatarConfig(
      skinTone:
          $enumDecodeNullable(
            _$SkinToneEnumMap,
            json['skinTone'],
            unknownValue: SkinTone.peach,
          ) ??
          SkinTone.peach,
      headShape:
          $enumDecodeNullable(
            _$HeadShapeEnumMap,
            json['headShape'],
            unknownValue: HeadShape.classic,
          ) ??
          HeadShape.classic,
      hairStyle:
          $enumDecodeNullable(
            _$HairStyleEnumMap,
            json['hairStyle'],
            unknownValue: HairStyle.trainer,
          ) ??
          HairStyle.trainer,
      hairColor:
          $enumDecodeNullable(
            _$HairColorEnumMap,
            json['hairColor'],
            unknownValue: HairColor.brown,
          ) ??
          HairColor.brown,
      eyes:
          $enumDecodeNullable(
            _$EyeExpressionEnumMap,
            json['eyes'],
            unknownValue: EyeExpression.trainer,
          ) ??
          EyeExpression.trainer,
      eyeColor:
          $enumDecodeNullable(
            _$EyeColorEnumMap,
            json['eyeColor'],
            unknownValue: EyeColor.dark,
          ) ??
          EyeColor.dark,
      eyebrows:
          $enumDecodeNullable(
            _$EyebrowStyleEnumMap,
            json['eyebrows'],
            unknownValue: EyebrowStyle.neutral,
          ) ??
          EyebrowStyle.neutral,
      mouth:
          $enumDecodeNullable(
            _$MouthExpressionEnumMap,
            json['mouth'],
            unknownValue: MouthExpression.smile,
          ) ??
          MouthExpression.smile,
      facialHair:
          $enumDecodeNullable(
            _$FacialHairEnumMap,
            json['facialHair'],
            unknownValue: FacialHair.none,
          ) ??
          FacialHair.none,
      headwear:
          $enumDecodeNullable(
            _$HeadwearEnumMap,
            json['headwear'],
            unknownValue: Headwear.none,
          ) ??
          Headwear.none,
      headwearColor:
          $enumDecodeNullable(
            _$HeadwearColorEnumMap,
            json['headwearColor'],
            unknownValue: HeadwearColor.red,
          ) ??
          HeadwearColor.red,
      glasses:
          $enumDecodeNullable(
            _$GlassesEnumMap,
            json['glasses'],
            unknownValue: Glasses.none,
          ) ??
          Glasses.none,
      glassesColor:
          $enumDecodeNullable(
            _$GlassesColorEnumMap,
            json['glassesColor'],
            unknownValue: GlassesColor.black,
          ) ??
          GlassesColor.black,
      accessory:
          $enumDecodeNullable(
            _$FaceAccessoryEnumMap,
            json['accessory'],
            unknownValue: FaceAccessory.none,
          ) ??
          FaceAccessory.none,
      shirtColor:
          $enumDecodeNullable(
            _$ShirtColorEnumMap,
            json['shirtColor'],
            unknownValue: ShirtColor.navy,
          ) ??
          ShirtColor.navy,
      background:
          $enumDecodeNullable(
            _$BackgroundPatternEnumMap,
            json['background'],
            unknownValue: BackgroundPattern.none,
          ) ??
          BackgroundPattern.none,
      bgColor: json['bgColor'] as String?,
      aura:
          $enumDecodeNullable(
            _$AuraEffectEnumMap,
            json['aura'],
            unknownValue: AuraEffect.none,
          ) ??
          AuraEffect.none,
    );

Map<String, dynamic> _$PixelAvatarConfigToJson(_PixelAvatarConfig instance) =>
    <String, dynamic>{
      'skinTone': _$SkinToneEnumMap[instance.skinTone]!,
      'headShape': _$HeadShapeEnumMap[instance.headShape]!,
      'hairStyle': _$HairStyleEnumMap[instance.hairStyle]!,
      'hairColor': _$HairColorEnumMap[instance.hairColor]!,
      'eyes': _$EyeExpressionEnumMap[instance.eyes]!,
      'eyeColor': _$EyeColorEnumMap[instance.eyeColor]!,
      'eyebrows': _$EyebrowStyleEnumMap[instance.eyebrows]!,
      'mouth': _$MouthExpressionEnumMap[instance.mouth]!,
      'facialHair': _$FacialHairEnumMap[instance.facialHair]!,
      'headwear': _$HeadwearEnumMap[instance.headwear]!,
      'headwearColor': _$HeadwearColorEnumMap[instance.headwearColor]!,
      'glasses': _$GlassesEnumMap[instance.glasses]!,
      'glassesColor': _$GlassesColorEnumMap[instance.glassesColor]!,
      'accessory': _$FaceAccessoryEnumMap[instance.accessory]!,
      'shirtColor': _$ShirtColorEnumMap[instance.shirtColor]!,
      'background': _$BackgroundPatternEnumMap[instance.background]!,
      'bgColor': instance.bgColor,
      'aura': _$AuraEffectEnumMap[instance.aura]!,
    };

const _$SkinToneEnumMap = {
  SkinTone.peach: 'peach',
  SkinTone.light: 'light',
  SkinTone.tan: 'tan',
  SkinTone.warmBrown: 'warmBrown',
  SkinTone.deepBronze: 'deepBronze',
};

const _$HeadShapeEnumMap = {
  HeadShape.classic: 'classic',
  HeadShape.round: 'round',
  HeadShape.square: 'square',
};

const _$HairStyleEnumMap = {
  HairStyle.trainer: 'trainer',
  HairStyle.spiky: 'spiky',
  HairStyle.messy: 'messy',
  HairStyle.sidePart: 'sidePart',
  HairStyle.curly: 'curly',
  HairStyle.buzz: 'buzz',
  HairStyle.long: 'long',
  HairStyle.wavy: 'wavy',
  HairStyle.ponytail: 'ponytail',
  HairStyle.bun: 'bun',
  HairStyle.bob: 'bob',
  HairStyle.braids: 'braids',
};

const _$HairColorEnumMap = {
  HairColor.brown: 'brown',
  HairColor.black: 'black',
  HairColor.golden: 'golden',
  HairColor.fireRed: 'fireRed',
  HairColor.emerald: 'emerald',
  HairColor.silver: 'silver',
};

const _$EyeExpressionEnumMap = {
  EyeExpression.trainer: 'trainer',
  EyeExpression.focused: 'focused',
  EyeExpression.happy: 'happy',
  EyeExpression.cool: 'cool',
  EyeExpression.wink: 'wink',
  EyeExpression.lashes: 'lashes',
};

const _$EyeColorEnumMap = {
  EyeColor.dark: 'dark',
  EyeColor.darkBrown: 'darkBrown',
  EyeColor.oceanBlue: 'oceanBlue',
  EyeColor.amber: 'amber',
  EyeColor.emerald: 'emerald',
  EyeColor.crimson: 'crimson',
};

const _$EyebrowStyleEnumMap = {
  EyebrowStyle.neutral: 'neutral',
  EyebrowStyle.intense: 'intense',
  EyebrowStyle.raised: 'raised',
  EyebrowStyle.soft: 'soft',
};

const _$MouthExpressionEnumMap = {
  MouthExpression.smile: 'smile',
  MouthExpression.smirk: 'smirk',
  MouthExpression.grin: 'grin',
  MouthExpression.neutral: 'neutral',
  MouthExpression.lipstick: 'lipstick',
};

const _$FacialHairEnumMap = {
  FacialHair.none: 'none',
  FacialHair.shaved: 'shaved',
  FacialHair.mustache: 'mustache',
  FacialHair.beard: 'beard',
  FacialHair.stubble: 'stubble',
  FacialHair.lightBeard: 'lightBeard',
};

const _$HeadwearEnumMap = {
  Headwear.none: 'none',
  Headwear.trainerCap: 'trainerCap',
  Headwear.beanie: 'beanie',
  Headwear.headphones: 'headphones',
  Headwear.bandana: 'bandana',
  Headwear.bow: 'bow',
  Headwear.flowerClip: 'flowerClip',
};

const _$HeadwearColorEnumMap = {
  HeadwearColor.red: 'red',
  HeadwearColor.blue: 'blue',
  HeadwearColor.black: 'black',
  HeadwearColor.white: 'white',
  HeadwearColor.gold: 'gold',
};

const _$GlassesEnumMap = {
  Glasses.none: 'none',
  Glasses.pixelShades: 'pixelShades',
  Glasses.retroRound: 'retroRound',
  Glasses.vrVisor: 'vrVisor',
};

const _$GlassesColorEnumMap = {
  GlassesColor.black: 'black',
  GlassesColor.gold: 'gold',
  GlassesColor.neon: 'neon',
  GlassesColor.silver: 'silver',
};

const _$FaceAccessoryEnumMap = {
  FaceAccessory.none: 'none',
  FaceAccessory.blush: 'blush',
  FaceAccessory.earring: 'earring',
};

const _$ShirtColorEnumMap = {
  ShirtColor.navy: 'navy',
  ShirtColor.crimson: 'crimson',
  ShirtColor.charcoal: 'charcoal',
  ShirtColor.emerald: 'emerald',
  ShirtColor.purple: 'purple',
  ShirtColor.amber: 'amber',
  ShirtColor.white: 'white',
  ShirtColor.teal: 'teal',
};

const _$BackgroundPatternEnumMap = {
  BackgroundPattern.none: 'none',
  BackgroundPattern.emerald: 'emerald',
  BackgroundPattern.ocean: 'ocean',
  BackgroundPattern.sunset: 'sunset',
  BackgroundPattern.purple: 'purple',
  BackgroundPattern.dark: 'dark',
  BackgroundPattern.slate: 'slate',
};

const _$AuraEffectEnumMap = {
  AuraEffect.none: 'none',
  AuraEffect.sparkles: 'sparkles',
};
