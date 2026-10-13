import 'package:upfler_mobile/features/habits/models/habit_enums.dart';

const habitTemplateNameMaxLength = 60;

String? validateHabitTemplate({
  required String name,
  required String? categoryId,
  required HabitType? habitType,
  required String? unitId,
}) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) {
    return 'Name is required';
  }
  if (trimmed.length > habitTemplateNameMaxLength) {
    return 'Name must be $habitTemplateNameMaxLength characters or fewer';
  }
  if (categoryId == null || categoryId.isEmpty) {
    return 'Category is required';
  }
  if (habitType == null) {
    return 'Habit type is required';
  }
  if (unitId == null || unitId.isEmpty) {
    return 'Unit is required';
  }
  return null;
}
