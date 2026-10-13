import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

part 'habit_template.freezed.dart';
part 'habit_template.g.dart';

@freezed
abstract class HabitTemplate with _$HabitTemplate {
  const factory HabitTemplate({
    required String id,
    @JsonKey(name: 'category_name') required String categoryName,
    required String name,
    @JsonKey(name: 'icon_url') String? iconUrl,
    @JsonKey(name: 'habit_type') required HabitType habitType,
    @JsonKey(name: 'unit_name') required String unitName,
    @JsonKey(name: 'unit_abbreviation') String? unitAbbreviation,
  }) = _HabitTemplate;

  factory HabitTemplate.fromJson(Map<String, dynamic> json) =>
      _$HabitTemplateFromJson(json);
}
