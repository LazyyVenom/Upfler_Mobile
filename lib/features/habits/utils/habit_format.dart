import 'package:upfler_mobile/features/habits/models/user_habit.dart';

String plainAmount(num value) {
  if (value % 1 == 0) {
    return value.toInt().toString();
  }
  return value.toString();
}

String unitSuffix(String? abbreviation) {
  if (abbreviation == null || abbreviation.isEmpty) {
    return '';
  }
  return ' ($abbreviation)';
}

int habitPercent(UserHabit habit) {
  if (habit.targetValue <= 0) {
    return 0;
  }
  final raw = (habit.value / habit.targetValue * 100).round();
  return raw > 100 ? 100 : raw;
}
