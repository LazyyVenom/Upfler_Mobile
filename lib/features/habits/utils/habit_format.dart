import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';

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

UiStreakPeriod streakPeriodFor(TargetType type) {
  return switch (type) {
    TargetType.daily => UiStreakPeriod.daily,
    TargetType.weekly => UiStreakPeriod.weekly,
    TargetType.monthly => UiStreakPeriod.monthly,
  };
}

String unitDisplay(String name, String? abbreviation) {
  final short = abbreviation?.trim() ?? '';
  return short.isEmpty || _unitStem(name) == _unitStem(short)
      ? name
      : '$name ($short)';
}

String _unitStem(String unit) =>
    unit.trim().toLowerCase().replaceFirst(RegExp(r's$'), '');

String unitFor(double amount, String? unit) {
  if (unit == null || unit.length < 3 || amount.abs() != 1) {
    return unit ?? '';
  }
  if (!RegExp(r'[a-z]s$').hasMatch(unit) ||
      RegExp(r'(ss|us|is)$').hasMatch(unit)) {
    return unit;
  }
  final dropsEs = RegExp(r'(ss|sh|ch|x|z)es$').hasMatch(unit);
  return unit.substring(0, unit.length - (dropsEs ? 2 : 1));
}
