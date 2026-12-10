import 'package:freezed_annotation/freezed_annotation.dart';

part 'pixel_avatar_config.freezed.dart';
part 'pixel_avatar_config.g.dart';

enum SkinTone { peach, light, tan, warmBrown, deepBronze }

enum HeadShape { classic, round, square }

enum HairStyle {
  trainer,
  spiky,
  messy,
  sidePart,
  curly,
  buzz,
  long,
  wavy,
  ponytail,
  bun,
  bob,
  braids,
}

enum HairColor { brown, black, golden, fireRed, emerald, silver }

enum EyeExpression { trainer, focused, happy, cool, wink, lashes }

enum EyeColor { dark, darkBrown, oceanBlue, amber, emerald, crimson }

enum EyebrowStyle { neutral, intense, raised, soft }

enum MouthExpression { smile, smirk, grin, neutral, lipstick }

enum FacialHair { none, shaved, mustache, beard, stubble, lightBeard }

enum Headwear { none, trainerCap, beanie, headphones, bandana, bow, flowerClip }

enum HeadwearColor { red, blue, black, white, gold }

enum Glasses { none, pixelShades, retroRound, vrVisor }

enum GlassesColor { black, gold, neon, silver }

enum FaceAccessory { none, blush, earring }

enum BackgroundPattern { none, emerald, ocean, sunset, purple, dark, slate }

enum AuraEffect { none, sparkles }

enum ShirtColor { navy, crimson, charcoal, emerald, purple, amber, white, teal }

@freezed
abstract class PixelAvatarConfig with _$PixelAvatarConfig {
  const factory PixelAvatarConfig({
    @Default(SkinTone.peach)
    @JsonKey(unknownEnumValue: SkinTone.peach, defaultValue: SkinTone.peach)
    SkinTone skinTone,
    @Default(HeadShape.classic)
    @JsonKey(
      unknownEnumValue: HeadShape.classic,
      defaultValue: HeadShape.classic,
    )
    HeadShape headShape,
    @Default(HairStyle.trainer)
    @JsonKey(
      unknownEnumValue: HairStyle.trainer,
      defaultValue: HairStyle.trainer,
    )
    HairStyle hairStyle,
    @Default(HairColor.brown)
    @JsonKey(unknownEnumValue: HairColor.brown, defaultValue: HairColor.brown)
    HairColor hairColor,
    @Default(EyeExpression.trainer)
    @JsonKey(
      unknownEnumValue: EyeExpression.trainer,
      defaultValue: EyeExpression.trainer,
    )
    EyeExpression eyes,
    @Default(EyeColor.dark)
    @JsonKey(unknownEnumValue: EyeColor.dark, defaultValue: EyeColor.dark)
    EyeColor eyeColor,
    @Default(EyebrowStyle.neutral)
    @JsonKey(
      unknownEnumValue: EyebrowStyle.neutral,
      defaultValue: EyebrowStyle.neutral,
    )
    EyebrowStyle eyebrows,
    @Default(MouthExpression.smile)
    @JsonKey(
      unknownEnumValue: MouthExpression.smile,
      defaultValue: MouthExpression.smile,
    )
    MouthExpression mouth,
    @Default(FacialHair.none)
    @JsonKey(unknownEnumValue: FacialHair.none, defaultValue: FacialHair.none)
    FacialHair facialHair,
    @Default(Headwear.none)
    @JsonKey(unknownEnumValue: Headwear.none, defaultValue: Headwear.none)
    Headwear headwear,
    @Default(HeadwearColor.red)
    @JsonKey(
      unknownEnumValue: HeadwearColor.red,
      defaultValue: HeadwearColor.red,
    )
    HeadwearColor headwearColor,
    @Default(Glasses.none)
    @JsonKey(unknownEnumValue: Glasses.none, defaultValue: Glasses.none)
    Glasses glasses,
    @Default(GlassesColor.black)
    @JsonKey(
      unknownEnumValue: GlassesColor.black,
      defaultValue: GlassesColor.black,
    )
    GlassesColor glassesColor,
    @Default(FaceAccessory.none)
    @JsonKey(
      unknownEnumValue: FaceAccessory.none,
      defaultValue: FaceAccessory.none,
    )
    FaceAccessory accessory,
    @Default(ShirtColor.navy)
    @JsonKey(unknownEnumValue: ShirtColor.navy, defaultValue: ShirtColor.navy)
    ShirtColor shirtColor,
    @Default(BackgroundPattern.none)
    @JsonKey(
      unknownEnumValue: BackgroundPattern.none,
      defaultValue: BackgroundPattern.none,
    )
    BackgroundPattern background,
    String? bgColor,
    @Default(AuraEffect.none)
    @JsonKey(unknownEnumValue: AuraEffect.none, defaultValue: AuraEffect.none)
    AuraEffect aura,
  }) = _PixelAvatarConfig;

  factory PixelAvatarConfig.fromJson(Map<String, dynamic> json) =>
      _$PixelAvatarConfigFromJson(json);
}
