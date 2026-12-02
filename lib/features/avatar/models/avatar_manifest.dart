import 'package:freezed_annotation/freezed_annotation.dart';

part 'avatar_manifest.freezed.dart';
part 'avatar_manifest.g.dart';

@freezed
abstract class AvatarAsset with _$AvatarAsset {
  const factory AvatarAsset({
    required String slug,
    required String slot,
    required String name,
    @JsonKey(name: 'color_channel') String? colorChannel,
  }) = _AvatarAsset;

  factory AvatarAsset.fromJson(Map<String, dynamic> json) =>
      _$AvatarAssetFromJson(json);
}

@freezed
abstract class AvatarManifest with _$AvatarManifest {
  const factory AvatarManifest({
    @JsonKey(name: 'items_by_slot')
    required Map<String, List<AvatarAsset>> itemsBySlot,
  }) = _AvatarManifest;

  factory AvatarManifest.fromJson(Map<String, dynamic> json) =>
      _$AvatarManifestFromJson(json);
}
