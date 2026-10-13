import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';

part 'tracker_unit.freezed.dart';
part 'tracker_unit.g.dart';

@freezed
abstract class TrackerUnit with _$TrackerUnit {
  const factory TrackerUnit({
    required String id,
    required String label,
    required String value,
    required UnitPosition position,
    required String category,
    @JsonKey(name: 'is_system') required bool isSystem,
  }) = _TrackerUnit;

  factory TrackerUnit.fromJson(Map<String, dynamic> json) =>
      _$TrackerUnitFromJson(json);
}

@freezed
abstract class TrackerUnitCreate with _$TrackerUnitCreate {
  const factory TrackerUnitCreate({
    required String label,
    required String value,
    @Default(UnitPosition.suffix) UnitPosition position,
    @Default('custom') String category,
  }) = _TrackerUnitCreate;

  factory TrackerUnitCreate.fromJson(Map<String, dynamic> json) =>
      _$TrackerUnitCreateFromJson(json);
}
