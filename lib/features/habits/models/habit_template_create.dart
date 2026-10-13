import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'habit_template_create.freezed.dart';
part 'habit_template_create.g.dart';

@freezed
abstract class HabitTemplateCreate with _$HabitTemplateCreate {
  const factory HabitTemplateCreate({
    @JsonKey(name: 'category_id') required String categoryId,
    required String name,
    @JsonKey(name: 'icon_id') String? iconId,
    @JsonKey(name: 'habit_type')
    @Default(HabitType.positive)
    HabitType habitType,
    @JsonKey(name: 'unit_id') required String unitId,
  }) = _HabitTemplateCreate;

  factory HabitTemplateCreate.fromJson(Map<String, dynamic> json) =>
      _$HabitTemplateCreateFromJson(json);
}

@freezed
abstract class HabitTemplateCreated with _$HabitTemplateCreated {
  const factory HabitTemplateCreated({
    required String id,
    @JsonKey(name: 'category_id') required String categoryId,
    required String name,
    @JsonKey(name: 'icon_id') String? iconId,
    @JsonKey(name: 'habit_type') required HabitType habitType,
    @JsonKey(name: 'is_approved') required bool isApproved,
    @JsonKey(name: 'unit_id') required String unitId,
  }) = _HabitTemplateCreated;

  factory HabitTemplateCreated.fromJson(Map<String, dynamic> json) =>
      _$HabitTemplateCreatedFromJson(json);
}
