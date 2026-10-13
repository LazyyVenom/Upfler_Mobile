// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_manifest.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AvatarAsset _$AvatarAssetFromJson(Map<String, dynamic> json) => _AvatarAsset(
  slug: json['slug'] as String,
  slot: json['slot'] as String,
  name: json['name'] as String,
  tier: json['tier'] as String,
  requiredValue: (json['required_value'] as num?)?.toInt() ?? 0,
  colorChannel: json['color_channel'] as String?,
  isUnlocked: json['is_unlocked'] as bool? ?? true,
);

Map<String, dynamic> _$AvatarAssetToJson(_AvatarAsset instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'slot': instance.slot,
      'name': instance.name,
      'tier': instance.tier,
      'required_value': instance.requiredValue,
      'color_channel': instance.colorChannel,
      'is_unlocked': instance.isUnlocked,
    };

_AvatarManifest _$AvatarManifestFromJson(Map<String, dynamic> json) =>
    _AvatarManifest(
      itemsBySlot: (json['items_by_slot'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map((e) => AvatarAsset.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ),
    );

Map<String, dynamic> _$AvatarManifestToJson(_AvatarManifest instance) =>
    <String, dynamic>{'items_by_slot': instance.itemsBySlot};
