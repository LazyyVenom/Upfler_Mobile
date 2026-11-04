import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';

part 'tracker.freezed.dart';
part 'tracker.g.dart';

@freezed
abstract class Tracker with _$Tracker {
  const factory Tracker({
    required String id,
    required String title,
    @JsonKey(name: 'current_value') required double currentValue,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'unit_label') String? unitLabel,
    @JsonKey(name: 'unit_position') required UnitPosition unitPosition,
    required double step,
    @JsonKey(name: 'color_theme') String? colorTheme,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _Tracker;

  factory Tracker.fromJson(Map<String, dynamic> json) =>
      _$TrackerFromJson(json);
}

@freezed
abstract class TrackerCreate with _$TrackerCreate {
  const factory TrackerCreate({
    required String title,
    @JsonKey(name: 'target_value') required double targetValue,
    @JsonKey(name: 'unit_label') String? unitLabel,
    @JsonKey(name: 'unit_position')
    @Default(UnitPosition.suffix)
    UnitPosition unitPosition,
    @Default(1) double step,
    @JsonKey(name: 'color_theme') String? colorTheme,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
  }) = _TrackerCreate;

  factory TrackerCreate.fromJson(Map<String, dynamic> json) =>
      _$TrackerCreateFromJson(json);
}

@freezed
abstract class TrackerUpdate with _$TrackerUpdate {
  const TrackerUpdate._();

  const factory TrackerUpdate({
    String? title,
    @JsonKey(name: 'target_value') double? targetValue,
    @JsonKey(name: 'unit_label') String? unitLabel,
    @JsonKey(name: 'unit_position') UnitPosition? unitPosition,
    double? step,
    @JsonKey(name: 'color_theme') String? colorTheme,
    @JsonKey(name: 'publishing_type') PublishingType? publishingType,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearUnitLabel,
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(false)
    bool clearColorTheme,
  }) = _TrackerUpdate;

  factory TrackerUpdate.fromJson(Map<String, dynamic> json) =>
      _$TrackerUpdateFromJson(json);

  Map<String, dynamic> toPatchJson() {
    final json = toJson()..removeWhere((_, value) => value == null);
    if (clearUnitLabel) json['unit_label'] = null;
    if (clearColorTheme) json['color_theme'] = null;
    return json;
  }
}

@freezed
abstract class TrackerEntry with _$TrackerEntry {
  const factory TrackerEntry({
    required String id,
    required double amount,
    String? note,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _TrackerEntry;

  factory TrackerEntry.fromJson(Map<String, dynamic> json) =>
      _$TrackerEntryFromJson(json);
}

@freezed
abstract class TrackerEntryCreate with _$TrackerEntryCreate {
  const factory TrackerEntryCreate({required double amount, String? note}) =
      _TrackerEntryCreate;

  factory TrackerEntryCreate.fromJson(Map<String, dynamic> json) =>
      _$TrackerEntryCreateFromJson(json);
}

@freezed
abstract class TrackerValueSet with _$TrackerValueSet {
  const factory TrackerValueSet({required double value, String? note}) =
      _TrackerValueSet;

  factory TrackerValueSet.fromJson(Map<String, dynamic> json) =>
      _$TrackerValueSetFromJson(json);
}
