import 'package:freezed_annotation/freezed_annotation.dart';

part 'xp_status.freezed.dart';
part 'xp_status.g.dart';

@freezed
abstract class XpStatus with _$XpStatus {
  const factory XpStatus({
    required int xp,
    required int level,
    @JsonKey(name: 'required_xp') required int requiredXp,
    @JsonKey(name: 'level_name') required String levelName,
    required String tier,
    @JsonKey(name: 'current_level_xp') required int currentLevelXp,
    @JsonKey(name: 'next_level_xp') int? nextLevelXp,
    @JsonKey(name: 'xp_into_level') required int xpIntoLevel,
    @JsonKey(name: 'xp_for_next_level') int? xpForNextLevel,
    @JsonKey(name: 'is_max_level') required bool isMaxLevel,
  }) = _XpStatus;

  factory XpStatus.fromJson(Map<String, dynamic> json) =>
      _$XpStatusFromJson(json);
}
